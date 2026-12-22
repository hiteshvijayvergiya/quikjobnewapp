import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'home_city.dart';

/// First run (prototype #/onboarding): a welcome, then "Where are you?" with popular cities and search.
/// The prototype's role and skills steps need multi-role accounts, which the API does not have yet.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  var _step = 0;
  var _query = '';
  City? _picked;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _picked = ref.read(homeCityProvider);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_picked != null) await ref.read(homeCityProvider.notifier).set(_picked);
    await ref.read(onboardingDoneProvider.notifier).finish();
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final siteName = ref.watch(settingsProvider).siteName;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
              child: Row(
                children: [
                  QjLogo(name: siteName, size: 28),
                  const Spacer(),
                  _Dots(count: 2, current: _step),
                  TextButton(onPressed: _finish, child: Text(context.l10n.onbSkip)),
                ],
              ),
            ),
            Expanded(child: _step == 0 ? _welcome(siteName) : _city()),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Row(
                children: [
                  if (_step > 0)
                    TextButton.icon(
                      onPressed: () => setState(() => _step = 0),
                      icon: const QjIcon(QjIcons.arrowL, size: 16),
                      label: Text(context.l10n.commonBack),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _step == 0 ? () => setState(() => _step = 1) : _finish,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_step == 0 ? context.l10n.onbContinue : context.l10n.onbGoHome),
                        const SizedBox(width: 8),
                        const QjIcon(QjIcons.arrowR, size: 16, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _welcome(String siteName) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(QjRadius.xl),
        child: Image.asset('assets/images/il-welcome.jpg', fit: BoxFit.cover, excludeFromSemantics: true),
      ),
      const SizedBox(height: 24),
      Text(context.l10n.onbWelcomeTitle, style: context.text.displaySmall),
      const SizedBox(height: 10),
      Text(context.l10n.onbWelcomeBody, style: context.text.bodyLarge?.copyWith(color: context.qj.ink2)),
    ],
  );

  Widget _city() {
    final cities = ref.watch(citySearchProvider(_query));
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(QjRadius.xl),
          child: Image.asset('assets/images/il-location.jpg', height: 160, fit: BoxFit.cover, excludeFromSemantics: true),
        ),
        const SizedBox(height: 20),
        Semantics(header: true, child: Text(context.l10n.onbWhereTitle, style: context.text.headlineMedium)),
        const SizedBox(height: 6),
        Text(context.l10n.onbWhereBody, style: context.text.bodyMedium),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: context.l10n.onbSearchCity,
            prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.search, size: 18)),
          ),
          textInputAction: TextInputAction.search,
          onChanged: (v) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 300), () => setState(() => _query = v));
          },
        ),
        const SizedBox(height: 16),
        switch (cities) {
          AsyncData(:final value) when value.isEmpty => Text(context.l10n.onbNoCity(_query), style: context.text.bodyMedium),
          AsyncData(:final value) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in value)
                ChoiceChip(
                  label: Text(c.name),
                  selected: _picked?.id == c.id,
                  onSelected: (_) => setState(() => _picked = c),
                  labelStyle: TextStyle(color: _picked?.id == c.id ? Colors.white : context.qj.ink2, fontWeight: FontWeight.w600),
                ),
            ],
          ),
          AsyncError(:final error) => ErrorState(error: error, onRetry: () => ref.invalidate(citySearchProvider(_query))),
          _ => const Padding(padding: EdgeInsets.all(24), child: LoadingState()),
        },
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current});
  final int count, current;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.authStepOf(current + 1, count),
    child: Row(
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(color: i <= current ? context.qj.cobalt : context.qj.line, borderRadius: BorderRadius.circular(QjRadius.pill)),
          ),
      ],
    ),
  );
}
