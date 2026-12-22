import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/core/ui/widgets.dart';

void main() {
  testWidgets('ClearIfText shows its button only while the box has text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: ClearIfText(controller: controller, child: const Text('clear')),
        ),
      ),
    );
    expect(find.text('clear'), findsNothing);

    controller.text = 'driver';
    await tester.pump();
    expect(find.text('clear'), findsOneWidget);

    controller.clear();
    await tester.pump();
    expect(find.text('clear'), findsNothing);
  });
}
