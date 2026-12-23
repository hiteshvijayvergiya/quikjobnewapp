import '../../core/config/shared_consts.g.dart';

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/validators.dart';
import '../auth/session.dart';
import 'account_repository.dart';
import 'account_widgets.dart';
import '../../l10n/l10n.dart';

/// /account/contact: add or change the mobile number and email, each confirmed with a code sent to the new one
/// (web ContactChange). [next] is where to go once one is saved, e.g. back to a local job that needs the number.
class ContactScreen extends ConsumerStatefulWidget {
  const ContactScreen({super.key, this.next});
  final String? next;

  @override
  ConsumerState<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends ConsumerState<ContactScreen> {
  ContactKind? _saved;

  void _onSaved(ContactKind kind) {
    final next = widget.next;
    if (next != null && next.startsWith('/') && !next.startsWith('//')) {
      showMessage(context, kind == ContactKind.phone ? context.l10n.accMobileSaved : context.l10n.accEmailSaved);
      return context.go(next);
    }
    setState(() => _saved = kind);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);
    return AccountPage(
      title: context.l10n.accountContact,
      icon: 'contact',
      body: KeepData(
        value: profile,
        onRetry: () => ref.invalidate(profileProvider),
        data: (p) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            PageIntro(context.l10n.accContactIntro),
            if (_saved == ContactKind.phone)
              Callout(title: context.l10n.accMobileSaved, text: ref.watch(settingsProvider).smsCodes ? context.l10n.accMobileSavedBody : ''),
            if (_saved == ContactKind.email) Callout(title: context.l10n.accEmailSaved, text: context.l10n.accEmailSavedBody),
            SettingsSection(
              title: context.l10n.accMobileNumber,
              icon: QjIcons.phone,
              children: [
                // a new key after a save starts the box over in its "view" step
                ContactChange(key: ValueKey('p-${p.phone}'), kind: ContactKind.phone, current: p.phone, verified: p.phoneVerified, onSaved: _onSaved),
              ],
            ),
            SettingsSection(
              title: context.l10n.accEmail,
              icon: QjIcons.mail,
              children: [
                ContactChange(key: ValueKey('e-${p.email}'), kind: ContactKind.email, current: p.email, verified: p.emailVerified, onSaved: _onSaved),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _Step { view, edit, code }

/// One contact: shows it, takes a new one, then the code sent to the new one. The account keeps the old contact
/// until the code is right.
class ContactChange extends ConsumerStatefulWidget {
  const ContactChange({super.key, required this.kind, required this.current, required this.verified, required this.onSaved});
  final ContactKind kind;
  final String? current;
  final bool verified;
  final ValueChanged<ContactKind> onSaved;

  @override
  ConsumerState<ContactChange> createState() => _ContactChangeState();
}

class _ContactChangeState extends ConsumerState<ContactChange> {
  final _form = GlobalKey<FormState>();
  final _value = TextEditingController();
  final _code = TextEditingController();
  var _step = _Step.view;

  /// The new contact in stored form, once a code went out for it.
  var _target = '';
  Timer? _timer;
  var _wait = 0;
  var _busy = false;
  ApiException? _error;

  bool get _phone => widget.kind == ContactKind.phone;

  /// No codes by SMS: the number is saved right away, not verified.
  bool get _direct => _phone && !ref.read(settingsProvider).smsCodes;

  @override
  void dispose() {
    _timer?.cancel();
    _value.dispose();
    _code.dispose();
    super.dispose();
  }

  String _shown(String v) => _phone ? showPhone(v, ref.read(settingsProvider).phoneCountryCode) : v;

  void _startTimer(int seconds) {
    _timer?.cancel();
    setState(() => _wait = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() => _wait--);
      if (_wait <= 0) t.cancel();
    });
  }

  /// Sends the code to [_target]. Problems with the contact itself (taken, already yours) go back to its box.
  Future<void> _send() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final after = await ref.read(accountRepositoryProvider).sendCode(widget.kind, _target);
      if (!mounted) return;
      _code.clear();
      setState(() => _step = _Step.code);
      _startTimer(after ?? ref.read(settingsProvider).otpResendSec);
    } on ApiException catch (e) {
      if (!mounted) return;
      // a code went out moments ago: take the code it sent
      if (e.code == ApiErrorCode.rateLimited && _step == _Step.edit) {
        setState(() => _step = _Step.code);
        _startTimer(ref.read(settingsProvider).otpResendSec);
      }
      setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _submitNew() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    final v = ref.read(validatorsProvider);
    _target = _phone ? v.normalizePhone(_value.text) : _value.text.trim().toLowerCase();
    if (_direct) return _save(() => ref.read(accountRepositoryProvider).savePhone(_target));
    await _send();
  }

  Future<void> _confirm() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    await _save(() => ref.read(accountRepositoryProvider).confirmContact(widget.kind, _target, _code.text));
  }

  Future<void> _save(Future<Profile> Function() call) async {
    setState(() => _busy = true);
    try {
      await call();
      // the rest of the app reads the number from the session (e.g. the local job form)
      await ref.read(sessionProvider.notifier).reload();
      ref.invalidate(profileProvider);
      if (mounted) widget.onSaved(widget.kind);
    } on ApiException catch (e) {
      if (!mounted) return;
      // a wrong or expired code: clear it so the next try starts clean
      if (e.fieldError('code') != null) _code.clear();
      setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _to(_Step step) => setState(() {
    _step = step;
    _error = null;
  });

  @override
  Widget build(BuildContext context) => switch (_step) {
    _Step.view => _viewRow(context),
    _Step.edit => _editForm(context),
    _Step.code => _codeForm(context),
  };

  Widget _viewRow(BuildContext context) {
    final current = widget.current;
    final label = _phone ? context.l10n.accMobileNumber : context.l10n.accEmail;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: 2),
        Text(
          current == null
              ? context.l10n.accNotAddedYet
              : widget.verified
              ? context.l10n.accContactVerified(_shown(current))
              : _direct
              ? _shown(current)
              : context.l10n.accContactNotVerified(_shown(current)),
          style: context.text.bodyMedium?.copyWith(color: context.qj.ink2),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (current != null && !widget.verified && !_direct)
              FilledButton.tonal(
                onPressed: () => context.push(
                  '/auth/verify-otp?purpose=${_phone ? 'verify_phone' : 'verify_email'}&next=${Uri.encodeComponent('/account/contact')}',
                ),
                child: Text(context.l10n.commonVerify),
              ),
            OutlinedButton(
              onPressed: () => _to(_Step.edit),
              child: Text(current == null ? (_phone ? context.l10n.accAddNumber : context.l10n.accAddEmail) : context.l10n.accChange),
            ),
          ],
        ),
      ],
    );
  }

  Widget _editForm(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final v = ref.watch(validatorsProvider);
    final label = _phone ? context.l10n.accMobileNumber : context.l10n.accEmail;
    final top = _error == null || _error!.fieldError(widget.kind.name) != null ? null : _error!.formMessage;
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FormErrorBanner(top),
          TextFormField(
            controller: _value,
            autofocus: true,
            keyboardType: _phone ? TextInputType.phone : TextInputType.emailAddress,
            autofillHints: [_phone ? AutofillHints.telephoneNumber : AutofillHints.email],
            inputFormatters: [LengthLimitingTextInputFormatter(_phone ? 20 : FieldMax.signInId)],
            validator: _phone ? v.phone : Validators.email,
            onFieldSubmitted: (_) => _submitNew(),
            decoration: InputDecoration(
              labelText: widget.current == null ? label : (_phone ? context.l10n.accNewMobileNumber : context.l10n.accNewEmail),
              hintText: _phone ? s.phoneExample : 'you@example.com',
              prefixText: _phone ? '+${s.phoneCountryCode} ' : null,
              prefixIcon: _phone ? null : const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.mail, size: 18)),
              errorText: _error?.fieldError(widget.kind.name),
            ),
          ),
          if (!_direct) ...[
            const SizedBox(height: 8),
            Text(_phone ? context.l10n.accCodeNoteNumber(s.otpLength) : context.l10n.accCodeNoteEmail(s.otpLength), style: context.text.bodySmall),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: BusyButton(
                  label: _direct ? context.l10n.commonSave : context.l10n.accSendCode,
                  busyLabel: _direct ? context.l10n.commonSave : context.l10n.accSending,
                  busy: _busy,
                  onPressed: _submitNew,
                ),
              ),
              const SizedBox(width: 8),
              TextButton(onPressed: _busy ? null : () => _to(_Step.view), child: Text(context.l10n.commonCancel)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _codeForm(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final codeError = _error?.fieldError('code');
    // e.g. someone else saved this number a moment ago: that error is about the contact, which has no box here
    final top = _error == null || codeError != null ? null : (_error!.fieldError(widget.kind.name) ?? _error!.formMessage);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(_phone ? context.l10n.accCheckNewNumber : context.l10n.accCheckNewEmail, style: context.text.titleSmall),
          ),
          const SizedBox(height: 4),
          Text(context.l10n.accCodeSentTo(s.otpLength, _shown(_target)), style: context.text.bodyMedium),
          const SizedBox(height: 12),
          FormErrorBanner(top),
          TextFormField(
            controller: _code,
            autofocus: true,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.oneTimeCode],
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(s.otpLength)],
            textAlign: TextAlign.center,
            style: context.text.headlineSmall?.copyWith(letterSpacing: 10),
            validator: ref.watch(validatorsProvider).otp,
            onChanged: (v) {
              if (v.length == s.otpLength && !_busy) _confirm();
            },
            decoration: InputDecoration(labelText: context.l10n.accCode, errorText: codeError),
          ),
          const SizedBox(height: 16),
          BusyButton(label: context.l10n.accVerifyAndSave, busyLabel: context.l10n.accChecking, busy: _busy, onPressed: _confirm),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton.icon(
                onPressed: _busy ? null : () => _to(_Step.edit),
                icon: const QjIcon(QjIcons.left, size: 16),
                label: Text(_phone ? context.l10n.accUseDifferentNumber : context.l10n.accUseDifferentEmail),
              ),
              _wait > 0
                  ? Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(context.l10n.accResendIn(_wait), style: context.text.bodySmall),
                    )
                  : TextButton(onPressed: _busy ? null : _send, child: Text(context.l10n.accSendNewCode)),
            ],
          ),
        ],
      ),
    );
  }
}
