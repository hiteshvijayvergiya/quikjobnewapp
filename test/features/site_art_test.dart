import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/features/tools/site_art.dart';

void main() {
  test('a picture address is the site plus assets/v2/<kind>/<slug>.webp', () {
    expect(siteArtUri('https://quikjob.in', 'games', 'sudoku').toString(), 'https://quikjob.in/assets/v2/games/sudoku.webp');
    expect(siteArtUri('https://quikjob.in/', 'tools', 'emi-calculator').toString(), 'https://quikjob.in/assets/v2/tools/emi-calculator.webp');
  });
  test('a slug cannot leave its folder and a bad site address gives no picture', () {
    expect(siteArtUri('https://quikjob.in', 'games', '../x').toString(), 'https://quikjob.in/assets/v2/games/..%2Fx.webp');
    expect(siteArtUri('javascript:alert(1)', 'games', 'sudoku'), isNull);
  });
}
