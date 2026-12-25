import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/validation/validators.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';

/// The secret of a Google or LinkedIn sign-in started in this app run: the API only gives a session to whoever
/// shows the verifier behind the challenge it was sent, so a stolen return link is useless.
/// shortcut: kept in memory only, so a sign-in whose app was killed while in the browser must start again; store it
/// in secure storage if that turns out to be common.
class PendingProviderSignIn {
  PendingProviderSignIn._();
  static String? verifier;
  static String? from;
}

/// 43 random characters (32 bytes, base64url), as PKCE asks.
String newVerifier([Random? random]) {
  final r = random ?? Random.secure();
  return base64Url.encode([for (var i = 0; i < 32; i++) r.nextInt(256)]).replaceAll('=', '');
}

/// base64url(sha256(verifier)) without padding: the S256 challenge.
String challengeOf(String verifier) => base64Url.encode(sha256.convert(ascii.encode(verifier)).bytes).replaceAll('=', '');

/// Google, LinkedIn and the emailed sign-in link under the sign-in and sign-up forms; each only while switched on.
/// The provider page opens in the browser and comes back on quikjob://app/auth/oauth-return.
class OtherSignIns extends ConsumerStatefulWidget {
  const OtherSignIns({super.key, this.from, this.accountType, this.emailLink = true});

  final String? from;

  /// From the sign-up screen: a new account gets this type without asking again.
  final String? accountType;
  final bool emailLink;

  @override
  ConsumerState<OtherSignIns> createState() => _OtherSignInsState();
}

class _OtherSignInsState extends ConsumerState<OtherSignIns> {
  String? _busy;
  String? _error;

  Future<void> _provider(String provider) async {
    setState(() {
      _busy = provider;
      _error = null;
    });
    try {
      final verifier = newVerifier();
      final res = await ref.read(apiProvider).post('/v1/auth/oauth/start', {
        'provider': provider,
        'client': 'app',
        'appChallenge': challengeOf(verifier),
        'accountType': ?widget.accountType,
      });
      PendingProviderSignIn.verifier = verifier;
      PendingProviderSignIn.from = widget.from;
      final ok = await launchUrl(Uri.parse(res.map['authorizeUrl'] as String), mode: LaunchMode.externalApplication);
      if (!ok && mounted) setState(() => _error = context.l10n.authProviderFailed);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final link = widget.emailLink && s.magicLinkOn;
    if (!s.googleOn && !s.linkedinOn && !link) return const SizedBox.shrink();
    final l = context.l10n;
    Widget spinner() => const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(l.authOr, style: context.text.bodySmall?.copyWith(color: context.qj.ink3))),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 12),
        if (_error != null) FormErrorBanner(_error),
        if (s.googleOn) ...[
          OutlinedButton.icon(
            onPressed: _busy == null ? () => _provider('google') : null,
            icon: _busy == 'google' ? spinner() : const QjIcon(QjIcons.globe, size: 18),
            label: Text(l.authContinueGoogle),
          ),
          const SizedBox(height: 8),
        ],
        if (s.linkedinOn) ...[
          OutlinedButton.icon(
            onPressed: _busy == null ? () => _provider('linkedin') : null,
            icon: _busy == 'linkedin' ? spinner() : const QjIcon(QjIcons.brief, size: 18),
            label: Text(l.authContinueLinkedIn),
          ),
          const SizedBox(height: 8),
        ],
        if (link)
          TextButton.icon(
            onPressed: _busy == null ? () => showDialog<void>(context: context, builder: (_) => const _EmailLinkDialog()) : null,
            icon: const QjIcon(QjIcons.mail, size: 18),
            label: Text(l.authEmailLink),
          ),
      ],
    );
  }
}

/// Asks for the email and sends the sign-in link; the answer is the same whether or not an account uses it.
class _EmailLinkDialog extends ConsumerStatefulWidget {
  const _EmailLinkDialog();

  @override
  ConsumerState<_EmailLinkDialog> createState() => _EmailLinkDialogState();
}

class _EmailLinkDialogState extends ConsumerState<_EmailLinkDialog> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  var _busy = false;
  String? _sentTo;
  ApiException? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final email = _email.text.trim();
      await ref.read(apiProvider).post('/v1/auth/magic/request', {'email': email});
      if (mounted) setState(() => _sentTo = email);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final minutes = ref.watch(settingsProvider).magicLinkMinutes;
    if (_sentTo != null) {
      return AlertDialog(
        title: Text(l.authLinkSent),
        content: Text(l.authLinkSentBody(_sentTo!, minutes)),
        actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.commonBack))],
      );
    }
    final top = _error == null || _error!.fieldError('email') != null ? null : _error!.formMessage;
    return AlertDialog(
      title: Text(l.authEmailLink),
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.authEmailLinkHint, style: context.text.bodySmall),
            const SizedBox(height: 12),
            FormErrorBanner(top),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              validator: Validators.email,
              onFieldSubmitted: (_) => _send(),
              decoration: InputDecoration(labelText: l.authEmail, errorText: _error?.fieldError('email')),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.commonCancel)),
        FilledButton(
          onPressed: _busy ? null : _send,
          child: _busy ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l.authSendLink),
        ),
      ],
    );
  }
}
