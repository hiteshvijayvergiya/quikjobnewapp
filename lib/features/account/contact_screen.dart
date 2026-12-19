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
      showMessage(context, kind == ContactKind.phone ? 'Mobile number saved' : 'Email saved');
      return context.go(next);
    }
    setState(() => _saved = kind);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);
    return AccountPage(
      title: 'Phone and email',
      body: KeepData(
        value: profile,
        onRetry: () => ref.invalidate(profileProvider),
        data: (p) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            const PageIntro('Buyers, employers and workers reach you on your number. You can log in with either.'),
            if (_saved == ContactKind.phone) const Callout(title: 'Mobile number saved', text: 'It is verified and on your account now.'),
            if (_saved == ContactKind.email)
              const Callout(title: 'Email saved', text: 'It is verified and on your account now. Log in with it next time.'),
            SettingsSection(
              title: 'Mobile number',
              icon: QjIcons.phone,
              children: [
                // a new key after a save starts the box over in its "view" step
                ContactChange(key: ValueKey('p-${p.phone}'), kind: ContactKind.phone, current: p.phone, verified: p.phoneVerified, onSaved: _onSaved),
              ],
            ),
            SettingsSection(
              title: 'Email',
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
  String get _noun => _phone ? 'number' : 'email';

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
    await _send();
  }

  Future<void> _confirm() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(accountRepositoryProvider).confirmContact(widget.kind, _target, _code.text);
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
    final label = _phone ? 'Mobile number' : 'Email';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: 2),
        Text(
          current == null ? 'Not added yet' : '${_shown(current)} · ${widget.verified ? 'verified' : 'not verified'}',
          style: context.text.bodyMedium?.copyWith(color: context.qj.ink2),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (current != null && !widget.verified)
              FilledButton.tonal(
                onPressed: () => context.push(
                  '/auth/verify-otp?purpose=${_phone ? 'verify_phone' : 'verify_email'}&next=${Uri.encodeComponent('/account/contact')}',
                ),
                child: const Text('Verify'),
              ),
            OutlinedButton(onPressed: () => _to(_Step.edit), child: Text(current == null ? 'Add $_noun' : 'Change')),
          ],
        ),
      ],
    );
  }

  Widget _editForm(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final v = ref.watch(validatorsProvider);
    final label = _phone ? 'Mobile number' : 'Email';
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
            inputFormatters: [LengthLimitingTextInputFormatter(_phone ? 20 : 254)],
            validator: _phone ? v.phone : Validators.email,
            onFieldSubmitted: (_) => _submitNew(),
            decoration: InputDecoration(
              labelText: widget.current == null ? label : 'New ${label.toLowerCase()}',
              hintText: _phone ? s.phoneExample : 'you@example.com',
              prefixText: _phone ? '+${s.phoneCountryCode} ' : null,
              prefixIcon: _phone ? null : const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.mail, size: 18)),
              errorText: _error?.fieldError(widget.kind.name),
            ),
          ),
          const SizedBox(height: 8),
          Text('We send a ${s.otpLength}-digit code to it. Your current $_noun stays until you enter the code.', style: context.text.bodySmall),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: BusyButton(label: 'Send code', busyLabel: 'Sending', busy: _busy, onPressed: _submitNew),
              ),
              const SizedBox(width: 8),
              TextButton(onPressed: _busy ? null : () => _to(_Step.view), child: const Text('Cancel')),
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
          Semantics(header: true, child: Text(_phone ? 'Check your new number' : 'Check your new email', style: context.text.titleSmall)),
          const SizedBox(height: 4),
          Text('We sent a ${s.otpLength}-digit code to ${_shown(_target)}.', style: context.text.bodyMedium),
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
            decoration: InputDecoration(labelText: 'Code', errorText: codeError),
          ),
          const SizedBox(height: 16),
          BusyButton(label: 'Verify and save', busyLabel: 'Checking', busy: _busy, onPressed: _confirm),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton.icon(
                onPressed: _busy ? null : () => _to(_Step.edit),
                icon: const QjIcon(QjIcons.left, size: 16),
                label: Text('Use a different $_noun'),
              ),
              _wait > 0
                  ? Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text('Resend in ${_wait}s', style: context.text.bodySmall),
                    )
                  : TextButton(onPressed: _busy ? null : _send, child: const Text('Send a new code')),
            ],
          ),
        ],
      ),
    );
  }
}
