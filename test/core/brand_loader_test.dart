import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/brand_loader.dart';

void main() {
  Widget host({bool still = false}) => MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: const Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: BrandLoader(label: 'Loading')),
    ),
  );

  testWidgets('the dot turns into each area in turn', (tester) async {
    await tester.pumpWidget(host());
    for (final name in brandMinis) {
      await tester.pump(const Duration(milliseconds: 600));
      final image = tester.widget<Image>(find.byType(Image)).image as AssetImage;
      expect(image.assetName, contains('mini-$name'));
    }
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('stays still when the phone asks for less motion', (tester) async {
    await tester.pumpWidget(host(still: true));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
  });
}
