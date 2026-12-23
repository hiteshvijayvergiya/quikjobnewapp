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

  // pa puts 0 in "one" too; ml and ur do not, but every one-form there still uses {count} and has an =0 form
  test('zero shows as zero in Malayalam, Punjabi and Urdu', () {
    const lastWord = {'ml': 'അവസാന', 'pa': 'ਆਖ਼ਰੀ', 'ur': 'آخری'};
    for (final MapEntry(key: code, value: last) in lastWord.entries) {
      final l = lookupAppLocalizations(Locale(code));
      expect(l.jobsCount(0), startsWith('0 '), reason: code);
      expect(l.jobsCount(0), isNot(l.jobsCount(1).replaceFirst('1', '0')), reason: '$code: zero takes the plural word');
      expect(l.jobsCount(1), startsWith('1 '), reason: code);
      expect(l.jobsCount(5), startsWith('5 '), reason: code);
      expect(l.chatOffersLeft(0), isNot(contains(last)), reason: code);
      expect(l.chatOffersLeft(1), contains(last), reason: code);
    }
  });

  // bn and mr put 0 in "one" too: zero must read like the "other" form, never like "1 job" or "your last offer"
  test('zero shows as zero in Bengali, Telugu and Marathi', () {
    const lastWord = {'bn': 'শেষ', 'te': 'చివరి', 'mr': 'शेवटची'};
    for (final MapEntry(key: code, value: last) in lastWord.entries) {
      final l = lookupAppLocalizations(Locale(code));
      expect(l.jobsCount(0), startsWith('0'), reason: code);
      expect(l.jobsCount(0), l.jobsCount(5).replaceFirst('5', '0'), reason: '$code: zero takes the plural word');
      expect(l.jobsCount(1), startsWith('1'), reason: code);
      expect(l.chatOffersLeft(0), isNot(contains(last)), reason: code);
      expect(l.chatOffersLeft(1), contains(last), reason: code);
    }
  });

  // gu and kn put 0 in "one" too; ta does not, but it gets the same =0 form and {count} in the one-form
  test('zero shows as zero in Tamil, Gujarati and Kannada', () {
    const lastWord = {'ta': 'கடைசி', 'gu': 'છેલ્લી', 'kn': 'ಕೊನೆಯ'};
    for (final MapEntry(key: code, value: last) in lastWord.entries) {
      final l = lookupAppLocalizations(Locale(code));
      expect(l.jobsCount(0), l.jobsCount(5).replaceFirst('5', '0'), reason: '$code: zero takes the plural word');
      expect(l.jobsCount(1), startsWith('1 '), reason: code);
      expect(l.jobsCount(1), isNot(l.jobsCount(5).replaceFirst('5', '1')), reason: '$code: one takes the singular word');
      expect(l.chatOffersLeft(0), isNot(contains(last)), reason: code);
      expect(l.chatOffersLeft(1), contains(last), reason: code);
    }
  });
}
