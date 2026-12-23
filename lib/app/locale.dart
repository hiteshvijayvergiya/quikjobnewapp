import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'providers.dart';

/// Hindi in Roman script, the way most people in India type it: readable by more people than Devanagari.
const hinglish = Locale.fromSubtags(languageCode: 'hi', scriptCode: 'Latn');

/// The language when the person has not picked one (owner rule): a phone set to Hindi gets Hindi, anyone else in
/// India gets Hinglish, everyone else English. India is the phone's region, or the IST clock when the region is
/// not set to India (many Indian phones ship as en_US).
Locale autoLocale(Locale device, {Duration? utcOffset}) {
  if (device.languageCode == 'hi') return const Locale('hi');
  final ist = (utcOffset ?? DateTime.now().timeZoneOffset) == const Duration(hours: 5, minutes: 30);
  return device.countryCode == 'IN' || ist ? hinglish : const Locale('en');
}

/// A language's own name, so anyone can find theirs.
String languageName(Locale l) => switch (l.toLanguageTag()) {
  'hi-Latn' => 'Hinglish',
  'hi' => 'हिन्दी',
  _ => 'English',
};

/// [autoLocale] for this phone; tests pin it to English.
// shortcut: read once at start, so a region change applies on the next app start; listen to didChangeLocales if needed.
final autoLocaleProvider = Provider<Locale>((ref) => autoLocale(WidgetsBinding.instance.platformDispatcher.locale));

/// English, Hinglish, Hindi, or null for [autoLocale]. Kept on the device, like the theme.
final localeProvider = NotifierProvider<LocaleController, Locale?>(LocaleController.new);

class LocaleController extends Notifier<Locale?> {
  static const _key = 'app.locale';

  @override
  Locale? build() {
    final tag = ref.read(prefsProvider).getString(_key);
    return AppLocalizations.supportedLocales.where((l) => l.toLanguageTag() == tag).firstOrNull;
  }

  Future<void> set(Locale? locale) async {
    state = locale;
    final prefs = ref.read(prefsProvider);
    await (locale == null ? prefs.remove(_key) : prefs.setString(_key, locale.toLanguageTag()));
  }
}
