import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/theme.dart';

double contrast(Color a, Color b) {
  final l = [a.computeLuminance(), b.computeLuminance()]..sort();
  return (l[1] + 0.05) / (l[0] + 0.05);
}

void main() {
  for (final (name, c) in [('light', QjColors.light), ('dark', QjColors.dark)]) {
    test('$name: text is readable (4.5:1) on what it is drawn on', () {
      final pairs = {
        'button': (QjTokensLight.onSky, c.sky),
        'chosen chip': (c.onChosen, c.chosen),
        'on cobalt': (c.onCobalt, c.cobalt),
        'white on a delete button': (QjTokensLight.white, c.rose),
        'coins card': (QjTokensLight.white, QjTokensLight.skyDeep),
        for (final (tone, ink, tint) in [
          ('mint', c.mintInk, c.mint50),
          ('rose', c.roseInk, c.rose50),
          ('marigold', c.marigoldInk, c.marigold50),
        ]) ...{'$tone on a card': (ink, c.surface), '$tone on the page': (ink, c.bg), '$tone on its tint': (ink, tint)},
        for (final (tone, ink) in [('ink', c.ink), ('ink2', c.ink2), ('ink3', c.ink3)]) '$tone on a filled box': (ink, c.surface2),
      };
      pairs.forEach((what, p) => expect(contrast(p.$1, p.$2), greaterThanOrEqualTo(4.5), reason: what));
    });
  }
}
