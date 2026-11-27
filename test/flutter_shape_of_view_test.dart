import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shape_of_view_null_safe/shape_of_view_null_safe.dart';

void main() {
  group('CutCornerShape', () {
    const rect = Rect.fromLTWH(0, 0, 100, 50);

    test('without a borderRadius is a plain rectangle', () {
      final path = CutCornerShape().build(rect: rect);

      expect(path.getBounds(), rect);
      // Sharp corners: the corners themselves are inside the shape.
      expect(path.contains(const Offset(0.5, 0.5)), isTrue);
      expect(path.contains(const Offset(99.5, 49.5)), isTrue);
    });

    test('with a borderRadius cuts the corners', () {
      final path = CutCornerShape(
        borderRadius: BorderRadius.circular(10),
      ).build(rect: rect);

      expect(path.contains(const Offset(1, 1)), isFalse);
      expect(path.contains(const Offset(50, 25)), isTrue);
    });

    testWidgets('without a borderRadius paints in a ShapeOfView', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: ShapeOfView(
              width: 100,
              height: 50,
              shape: CutCornerShape(),
              child: const ColoredBox(color: Colors.blue),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });
}
