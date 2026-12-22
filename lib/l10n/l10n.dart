import 'package:material_ui/material_ui.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The app's strings plus Material's own (dialog buttons, date pickers) in English and Hindi.
/// Material's come from material_ui, not flutter_localizations, so its widgets find them.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates];

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Strings for code that has no BuildContext (validators, Fmt). QuikJobApp sets it on every build.
// shortcut: one app-wide value, right while the app has one window; pass AppLocalizations in if that changes.
AppLocalizations appL10n = lookupAppLocalizations(const Locale('en'));
