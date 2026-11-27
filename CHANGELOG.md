## 3.1.2

* Fixed `CutCornerShape()` crashing when no `borderRadius` is given
* Fixed shapes being drawn at the wrong position when `ShapeOfViewBorder` is used outside `ShapeOfView`, e.g. in a `ShapeDecoration`
* Fixed `StarShape` drawing a stray line from the top-left corner
* `ShapeOfView` and `CustomShape` now say what is missing when `shape` or `builder` is left out
* `ShapeOfView` and `ShapeOfViewBorder` now have const constructors
* Fixed the install instructions and code snippets in the README
* Added repository, issue tracker and topics to the pubspec
* Turned on `flutter_lints` for the package
* Example: moved the page into `main.dart` and replaced the default counter test

## 3.1.1

* Improved documentation formatting in `roundrect.dart` and `arc.dart` files
* Enhanced formatting and added `flutter_lints` to example project
* Minor dependency upgrades

## 3.1.0

* Updated example project to latest Flutter SDK
* Added detailed comments and examples for all shape classes
* Upgraded dependencies and updated Dart and Flutter SDK constraints
* Project maintenance: removed unnecessary files and fixed warnings

## 3.0.0

* Updated Project to latest dependencies
* Added support for Dart 3

## 2.0.0

* Added Null Safety