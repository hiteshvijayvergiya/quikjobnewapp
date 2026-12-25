import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../tools/site_page.dart' show siteUrlProvider;
import 'auth_widgets.dart';
import 'login_screen.dart' show safeNext;
import 'other_sign_ins.dart';
import 'session.dart';
import 'two_factor_step.dart';

/// Shared frame of the screens a sign-in link opens: busy, the authenticator-app step, or what went wrong.
class _LinkSignIn extends ConsumerStatefulWidget {
  const _LinkSignIn({required this.run, this.from, this.button});

  /// Signs in; null means it already moved on.
  final Future<SignInStep?> Function(WidgetRef ref) run;
  final String? from;

  /// Title, text and button label when the person must press to sign in (the emailed link); null starts at once.
  final (String, String, String)? button;

  @override
  ConsumerState<_LinkSignIn> createState() => _LinkSignInState();
}

class _LinkSignInState extends ConsumerState<_LinkSignIn> {
  var _busy = false;
  String? _error;
  String? _challenge;

  @override
  void initState() {
    super.initState();
    if (widget.button == null) WidgetsBinding.instance.addPostFrameCallback((_) => _go());
  }

  Future<void> _go() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final step = await widget.run(ref);
      if (!mounted || step == null) return;
      if (step.challenge != null) return setState(() => _challenge = step.challenge);
      _signedIn(step.restored);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _signedIn(bool restored) {
    if (restored) showMessage(context, context.l10n.authRestored);
    context.go(safeNext(widget.from));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_challenge != null) return TwoFactorStep(challenge: _challenge!, onDone: _signedIn, onRestart: () => context.go('/auth/login'));
    final button = widget.button;
    return AuthScaffold(
      children: [
        if (_error != null) ...[
          AuthHeading(l.authProviderFailed, ''),
          FormErrorBanner(_error),
          const SizedBox(height: 8),
          FilledButton(onPressed: () => context.go('/auth/login'), child: Text(l.authProviderStartAgain)),
        ] else if (button != null) ...[
          AuthHeading(button.$1, button.$2),
          BusyButton(label: button.$3, busy: _busy, onPressed: _go),
        ] else ...[
          AuthHeading(l.authProviderFinishing, ''),
          const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
        ],
      ],
    );
  }
}

/// quikjob://app/auth/oauth-return?code=: the browser hands a Google or LinkedIn sign-in back to the app.
class ProviderReturnScreen extends StatelessWidget {
  const ProviderReturnScreen({super.key, required this.code});
  final String code;

  @override
  Widget build(BuildContext context) => _LinkSignIn(
    from: PendingProviderSignIn.from,
    run: (ref) async {
      final verifier = PendingProviderSignIn.verifier;
      // the app was closed while in the browser, or the link did not come from this app run
      if (verifier == null || code.isEmpty) throw ApiException(ApiErrorCode.validation, context.l10n.authProviderFailed);
      PendingProviderSignIn.verifier = null;
      return ref.read(sessionProvider.notifier).exchangeProviderCode(code: code, verifier: verifier);
    },
  );
}

/// `https://quikjob.in/auth/oauth/<provider>/callback` opened in the app (App Links): an app sign-in finishes here;
/// one the website started goes on in the browser, which holds its cookie.
class ProviderCallbackScreen extends StatelessWidget {
  const ProviderCallbackScreen({super.key, required this.uri});
  final Uri uri;

  @override
  Widget build(BuildContext context) => _LinkSignIn(
    from: PendingProviderSignIn.from,
    run: (ref) async {
      final failed = context.l10n.authProviderFailed;
      final verifier = PendingProviderSignIn.verifier;
      if (verifier == null) {
        final web = Uri.parse(ref.read(siteUrlProvider)).replace(path: uri.path, query: uri.hasQuery ? uri.query : null);
        await launchUrl(web, mode: LaunchMode.inAppBrowserView);
        if (context.mounted) context.go('/auth/login');
        return null;
      }
      final q = uri.queryParameters;
      final provider = uri.pathSegments.length > 2 ? uri.pathSegments[2] : '';
      final res = await ref.read(apiProvider).post('/v1/auth/oauth/$provider/finish', {'code': q['code'] ?? '', 'state': q['state'] ?? ''});
      final code = res.map['code'] as String?;
      if (code == null) throw ApiException(ApiErrorCode.validation, failed);
      PendingProviderSignIn.verifier = null;
      return ref.read(sessionProvider.notifier).exchangeProviderCode(code: code, verifier: verifier);
    },
  );
}

/// /auth/magic?token=: the emailed sign-in link. It signs in on a press, so a mail scanner cannot use it up.
class MagicLinkScreen extends StatelessWidget {
  const MagicLinkScreen({super.key, required this.token});
  final String token;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return _LinkSignIn(
      button: (l.authMagicTitle, l.authMagicText, l.authMagicButton),
      run: (ref) => ref.read(sessionProvider.notifier).loginWithLink(token),
    );
  }
}
