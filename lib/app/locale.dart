import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'providers.dart';

/// Hindi in Roman script, the way most people in India type it: readable by more people than Devanagari.
const hinglish = Locale.fromSubtags(languageCode: 'hi', scriptCode: 'Latn');

/// Every language's own name in its own script, so anyone can find theirs. The order is the pickers' order.
const _languageNames = {
  'en': 'English',
  'hi-Latn': 'Hinglish',
  'hi': 'हिन्दी',
  'bn': 'বাংলা',
  'te': 'తెలుగు',
  'mr': 'मराठी',
  'ta': 'தமிழ்',
  'gu': 'ગુજરાતી',
  'kn': 'ಕನ್ನಡ',
  'ml': 'മലയാളം',
  'pa': 'ਪੰਜਾਬੀ',
  'ur': 'اردو',
};

/// The language when the person has not picked one (owner rule): a phone set to a language the app has gets it
/// (Hindi, Bengali, Tamil...), anyone else in India gets Hinglish, everyone else English. India is the phone's region,
/// or the IST clock when the region is not set to India (many Indian phones ship as en_US).
Locale autoLocale(Locale device, {Duration? utcOffset}) {
  final own = AppLocalizations.supportedLocales.where((l) => l.languageCode == device.languageCode && l.scriptCode == null);
  if (device.languageCode != 'en' && own.isNotEmpty) return own.first;
  final ist = (utcOffset ?? DateTime.now().timeZoneOffset) == const Duration(hours: 5, minutes: 30);
  return device.countryCode == 'IN' || ist ? hinglish : const Locale('en');
}

/// A language's own name, so anyone can find theirs.
String languageName(Locale l) => _languageNames[l.toLanguageTag()] ?? l.toLanguageTag();

/// Every language the app has, in a fixed order: English, Hinglish, Hindi, then the rest; one without a name goes last.
List<Locale> get appLanguages {
  final order = _languageNames.keys.toList();
  int rank(Locale l) => switch (order.indexOf(l.toLanguageTag())) {
    -1 => order.length,
    final i => i,
  };
  return [...AppLocalizations.supportedLocales]..sort((a, b) => rank(a).compareTo(rank(b)));
}

/// The languages people can pick: [appLanguages] less the ones staff turned off. English always stays, as every text has it.
List<Locale> offeredLanguages(Set<String> offered) => [
  for (final l in appLanguages)
    if (offered.isEmpty || l == const Locale('en') || offered.contains(l.toString())) l,
];

/// The languages on offer now; every one until the settings are loaded.
final offeredLanguagesProvider = Provider<List<Locale>>((ref) => offeredLanguages(ref.watch(appDataProvider).value?.settings.languages ?? const {}));

/// The language on screen: the person's pick, else [autoLocale]; English when staff do not offer that one.
final screenLocaleProvider = Provider<Locale>((ref) {
  final Locale wanted = ref.watch(localeProvider) ?? ref.watch(autoLocaleProvider);
  return ref.watch(offeredLanguagesProvider).contains(wanted) ? wanted : const Locale('en');
});

/// [autoLocale] for this phone; tests pin it to English.
// shortcut: read once at start, so a region change applies on the next app start; listen to didChangeLocales if needed.
final autoLocaleProvider = Provider<Locale>((ref) => autoLocale(WidgetsBinding.instance.platformDispatcher.locale));

/// One of [appLanguages], or null for [autoLocale]. Kept on the device, like the theme.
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
