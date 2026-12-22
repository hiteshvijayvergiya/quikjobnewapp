import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'providers.dart';

/// English, Hindi, or null to follow the phone. Kept on the device, like the theme.
final localeProvider = NotifierProvider<LocaleController, Locale?>(LocaleController.new);

class LocaleController extends Notifier<Locale?> {
  static const _key = 'app.locale';

  @override
  Locale? build() {
    final code = ref.read(prefsProvider).getString(_key);
    return AppLocalizations.supportedLocales.where((l) => l.languageCode == code).firstOrNull;
  }

  Future<void> set(Locale? locale) async {
    state = locale;
    final prefs = ref.read(prefsProvider);
    await (locale == null ? prefs.remove(_key) : prefs.setString(_key, locale.languageCode));
  }
}
