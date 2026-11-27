import 'package:flutter_shape_of_view_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shape_of_view_null_safe/shape_of_view_null_safe.dart';

void main() {
  testWidgets('example app shows the header and every shape', (tester) async {
    await tester.pumpWidget(const MyApp());
    // The header background keeps animating, so pump a frame instead of
    // waiting for it to settle.
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Hugh Jackman'), findsOneWidget);
    // The diagonal header plus the nine shapes in the grid.
    expect(find.byType(ShapeOfView), findsNWidgets(10));
    expect(tester.takeException(), isNull);
  });
}
