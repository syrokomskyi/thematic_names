# Example

This example demonstrates `thematic_names` in a single-file Dart program: it writes all one thousand star names to a text file and prints four drawn names.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The program writes `_output/all_names.txt` below the working directory and prints that path before drawing four names. The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
