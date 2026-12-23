import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/app/locale.dart';
import 'package:quikjob/core/config/enum_labels.g.dart';

void main() {
  test('every app language has every label the English list has, for the enums it translates', () {
    final json = jsonDecode(File('assets/fallback/enums.json').readAsStringSync()) as Map<String, dynamic>;
    final english = (json['data'] ?? json) as Map<String, dynamic>;
    final languages = [for (final l in appLanguages) l.toString()].where((l) => l != 'en');
    expect(enumLabels.keys.toSet(), languages.toSet());
    final missing = [
      for (final MapEntry(key: lang, value: enums) in enumLabels.entries)
        for (final MapEntry(key: name, value: labels) in enums.entries)
          for (final o in (english[name] as List? ?? const []))
            if ((labels[(o as Map)['value']] ?? '').isEmpty) '$lang $name.${o['value']}',
    ];
    expect(missing, isEmpty);
  });
}
