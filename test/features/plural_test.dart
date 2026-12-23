import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/l10n/l10n.dart';

void main() {
  // Hindi plural rules put 0 in the "one" form: a "1" written into that form showed "1 job" for zero results
  test('zero shows as zero in every language', () {
    for (final locale in [const Locale('en'), const Locale('hi'), hinglish]) {
      final l = lookupAppLocalizations(locale);
      expect(l.jobsCount(0), startsWith('0 '), reason: '$locale');
      expect(l.jobsCount(0), isNot(l.jobsCount(1).replaceFirst('1', '0')), reason: '$locale: zero takes the plural word');
      expect(l.jobsCount(1), startsWith('1 '), reason: '$locale');
      expect(l.jobsCount(5), startsWith('5 '), reason: '$locale');
      expect(l.chatOffersLeft(0), isNot(contains(locale.languageCode == 'en' ? 'last' : 'aakhri')), reason: '$locale');
    }
  });
}
