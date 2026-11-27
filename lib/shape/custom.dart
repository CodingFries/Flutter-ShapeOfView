import 'package:flutter/material.dart';
import 'package:shape_of_view_null_safe/shape_of_view_null_safe.dart';

typedef ShapeBuilder = Path Function(Rect? rect);

class CustomShape extends Shape {
  final ShapeBuilder? builder;

  /// Creates a shape drawn by [builder], which gets the bounding rect and
  /// returns the [Path] to draw.
  ///
  /// Throws an [AssertionError] if [builder] is null.
  CustomShape({this.builder})
    : assert(
        builder != null,
        'CustomShape needs a builder that returns the Path to draw.',
      );

  @override
  Path build({Rect? rect, double? scale}) {
    return generatePath(rect: rect);
  }

  Path generatePath({Rect? rect}) {
    return builder!(rect);
  }
}
