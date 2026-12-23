import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';

/// The auth pages' frame (prototype .auth-main on a phone): logo on top, the form in a scroll view.
class AuthScaffold extends ConsumerWidget {
  const AuthScaffold({super.key, required this.children, this.onBack});
  final List<Widget> children;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final siteName = ref.watch(settingsProvider).siteName;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    tooltip: context.l10n.commonBack,
                    onPressed: onBack ?? () => context.canPop() ? context.pop() : context.go('/'),
                    icon: const QjIcon(QjIcons.arrowL, size: 22),
                  ),
                  const SizedBox(width: 4),
                  QjLogo(name: siteName, size: 26),
                ],
              ),
            ),
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 32), children: children),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthHeading extends StatelessWidget {
  const AuthHeading(this.title, this.subtitle, {super.key});
  final String title, subtitle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(title, style: context.text.headlineMedium)),
        const SizedBox(height: 6),
        Text(subtitle, style: context.text.bodyMedium),
      ],
    ),
  );
}

/// Password box with the show / hide eye from the prototype.
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.validator,
    this.errorText,
    this.newPassword = false,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String> validator;
  final String? errorText;
  final bool newPassword;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  var _hidden = true;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    obscureText: _hidden,
    autofillHints: [widget.newPassword ? AutofillHints.newPassword : AutofillHints.password],
    textInputAction: widget.onSubmitted == null ? TextInputAction.next : TextInputAction.done,
    onFieldSubmitted: (_) => widget.onSubmitted?.call(),
    validator: widget.validator,
    decoration: InputDecoration(
      labelText: widget.label,
      errorText: widget.errorText,
      prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.lock, size: 18)),
      suffixIcon: IconButton(
        tooltip: _hidden ? context.l10n.authShowPassword : context.l10n.authHidePassword,
        onPressed: () => setState(() => _hidden = !_hidden),
        icon: QjIcon(_hidden ? QjIcons.eye : QjIcons.eyeOff, size: 18),
      ),
    ),
  );
}
