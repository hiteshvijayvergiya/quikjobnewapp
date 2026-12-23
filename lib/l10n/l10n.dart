import 'package:material_ui/material_ui.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The app's strings plus Material's own (dialog buttons, date pickers) in English and Hindi.
/// Material's come from material_ui, not flutter_localizations, so its widgets find them.
final appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  // Hinglish: Material's own words (counters, date pickers, screen-reader tab names) in English, never Devanagari
  for (final d in GlobalMaterialLocalizations.delegates) _EnglishForHinglish(d),
  ...GlobalMaterialLocalizations.delegates,
];

/// Loads [inner]'s English strings for hi-Latn; the first delegate of a type that supports a locale wins.
class _EnglishForHinglish<T> extends LocalizationsDelegate<T> {
  const _EnglishForHinglish(this.inner);
  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'hi' && locale.scriptCode == 'Latn';

  @override
  Future<T> load(Locale locale) => inner.load(const Locale('en'));

  @override
  bool shouldReload(_EnglishForHinglish<T> old) => false;

  @override
  Type get type => inner.type;
}

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Strings for code that has no BuildContext (validators, Fmt). QuikJobApp sets it on every build.
// shortcut: one app-wide value, right while the app has one window; pass AppLocalizations in if that changes.
AppLocalizations appL10n = lookupAppLocalizations(const Locale('en'));
