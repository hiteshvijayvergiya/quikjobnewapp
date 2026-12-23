import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../bootstrap/scene_page.dart';

/// The auth pages' frame: the town picture with the logo and the language, and the form on the sheet over it.
class AuthScaffold extends ConsumerWidget {
  const AuthScaffold({super.key, required this.children, this.onBack, this.scene = 'login', this.share = 0.32});
  final List<Widget> children;
  final VoidCallback? onBack;

  /// The page's own picture from assets/images/scenes: login, signup, code, forgot or two-step.
  final String scene;
  final double share;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ScenePage(
    scene: Scene('scenes/$scene', alignment: const Alignment(0, 0.4)),
    share: share,
    top: [
      BackPill(onTap: onBack ?? () => context.canPop() ? context.pop() : context.go('/')),
      LogoPill(ref.watch(settingsProvider).siteName),
      const LanguagePill(),
    ],
    children: children,
  );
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

/// A one-time code as one box per digit. It is a single text field under the boxes, so pasting, SMS autofill and screen
/// readers work as in any field. A full code calls [onCompleted]; a new [errorText] shakes the boxes.
class CodeField extends StatefulWidget {
  const CodeField({
    super.key,
    required this.controller,
    required this.length,
    required this.label,
    required this.validator,
    required this.onCompleted,
    this.focusNode,
    this.errorText,
  });

  final TextEditingController controller;
  final int length;
  final String label;
  final FormFieldValidator<String> validator;
  final VoidCallback onCompleted;
  final FocusNode? focusNode;
  final String? errorText;

  @override
  State<CodeField> createState() => _CodeFieldState();
}

class _CodeFieldState extends State<CodeField> with SingleTickerProviderStateMixin {
  late final _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 360));
  late final _focus = widget.focusNode ?? FocusNode();

  static const _height = 58.0;

  @override
  void didUpdateWidget(CodeField old) {
    super.didUpdateWidget(old);
    if (widget.errorText != null && old.errorText == null && !MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
  }

  @override
  void dispose() {
    _shake.dispose();
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  void _toEnd() => widget.controller.selection = TextSelection.collapsed(offset: widget.controller.text.length);

  @override
  Widget build(BuildContext context) {
    const none = InputBorder.none;
    return AnimatedBuilder(
      animation: _shake,
      builder: (_, child) => Transform.translate(offset: Offset(math.sin(_shake.value * math.pi * 6) * 7 * (1 - _shake.value), 0), child: child),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: _height,
            child: ListenableBuilder(
              listenable: Listenable.merge([widget.controller, _focus]),
              builder: (context, _) => Row(
                // digits read left to right in every language
                textDirection: TextDirection.ltr,
                spacing: 8,
                children: [for (var i = 0; i < widget.length; i++) Expanded(child: _box(i))],
              ),
            ),
          ),
          Semantics(
            label: widget.label,
            child: TextSelectionTheme(
              data: const TextSelectionThemeData(selectionColor: Colors.transparent, selectionHandleColor: Colors.transparent),
              child: TextFormField(
                controller: widget.controller,
                focusNode: _focus,
                autofocus: true,
                showCursor: false,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(widget.length)],
                textInputAction: TextInputAction.done,
                style: const TextStyle(color: Colors.transparent, fontSize: 16, height: 1.25),
                validator: widget.validator,
                onTap: _toEnd,
                onChanged: (v) {
                  if (v.length == widget.length) widget.onCompleted();
                },
                onFieldSubmitted: (_) => widget.onCompleted(),
                decoration: InputDecoration(
                  filled: false,
                  border: none,
                  enabledBorder: none,
                  focusedBorder: none,
                  errorBorder: none,
                  focusedErrorBorder: none,
                  contentPadding: const EdgeInsets.symmetric(vertical: (_height - 20) / 2),
                  errorText: widget.errorText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _box(int i) {
    final c = context.qj;
    final text = widget.controller.text;
    final filled = i < text.length;
    final next = _focus.hasFocus && i == math.min(text.length, widget.length - 1);
    final wrong = widget.errorText != null && text.isEmpty;
    final still = MediaQuery.disableAnimationsOf(context);
    return AnimatedContainer(
      duration: Duration(milliseconds: still ? 0 : 140),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: filled ? c.cobalt50 : c.surface2,
        borderRadius: BorderRadius.circular(QjRadius.md),
        border: Border.all(
          color: wrong
              ? c.rose
              : next
              ? c.cobalt
              : filled
              ? c.sky
              : c.lineStrong,
          width: next || wrong ? 2 : 1.5,
        ),
      ),
      child: AnimatedScale(
        scale: filled ? 1 : 0.6,
        duration: Duration(milliseconds: still ? 0 : 140),
        curve: Curves.easeOutBack,
        child: ExcludeSemantics(
          child: Text(filled ? text[i] : '', style: context.text.headlineMedium, textScaler: TextScaler.noScaling),
        ),
      ),
    );
  }
}
