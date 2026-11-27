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

  group('ShapeOfViewBorder', () {
    final shapes = <String, Shape>{
      'RoundRectShape': RoundRectShape(),
      'CutCornerShape': CutCornerShape(borderRadius: BorderRadius.circular(8)),
      'BubbleShape': BubbleShape(),
      'CircleShape': CircleShape(),
      'ArcShape': ArcShape(),
      'DiagonalShape': DiagonalShape(),
      'PolygonShape': PolygonShape(),
      'StarShape': StarShape(noOfPoints: 5),
      'TriangleShape': TriangleShape(),
      'CustomShape': CustomShape(
        builder: (rect) => Path()..addRect(Offset.zero & rect!.size),
      ),
    };

    // ShapeDecoration, Ink and others pass the widget's position, not (0, 0).
    const rect = Rect.fromLTWH(100, 200, 90, 90);

    for (final MapEntry(key: name, value: shape) in shapes.entries) {
      test('draws $name inside a rect that is not at the origin', () {
        final path = ShapeOfViewBorder(shape: shape).getOuterPath(rect);

        expect(rect.inflate(0.01).contains(path.getBounds().topLeft), isTrue);
        expect(
          rect.inflate(0.01).contains(path.getBounds().bottomRight),
          isTrue,
        );
        expect(path.contains(rect.center), isTrue);
      });
    }
  });

  group('StarShape', () {
    test('path starts at a point of the star, not at (0, 0)', () {
      // A 5-pointed star of radius 50, centred in a 200x100 rect. Its widest
      // points are 50 * sin(72°) from the centre.
      final path = StarShape(
        noOfPoints: 5,
      ).build(rect: const Rect.fromLTWH(0, 0, 200, 100));
      final bounds = path.getBounds();

      expect(bounds.left, closeTo(100 - 50 * 0.951057, 0.001));
      expect(bounds.right, closeTo(100 + 50 * 0.951057, 0.001));
      expect(bounds.top, closeTo(0, 0.001));
    });
  });

  group('missing arguments', () {
    test('ShapeOfView without a shape says what is missing', () {
      expect(
        () => ShapeOfView(),
        throwsA(
          isA<AssertionError>().having(
            (e) => e.message,
            'message',
            contains('ShapeOfView needs a shape'),
          ),
        ),
      );
    });

    test('CustomShape without a builder says what is missing', () {
      expect(
        () => CustomShape(),
        throwsA(
          isA<AssertionError>().having(
            (e) => e.message,
            'message',
            contains('CustomShape needs a builder'),
          ),
        ),
      );
    });
  });
}
