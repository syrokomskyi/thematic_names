import 'dart:io';

import 'package:thematic_names/thematic_names.dart';

void main() {
  // get a set of 1000 unique star names
  final names = Names.stars(languageCode: SupportedLanguage.english);

  // all 1000 names
  final titles = names.all.map((r) => r.title);
  const file = '_output/all_names.txt';
  File(file)
    ..createSync(recursive: true)
    ..writeAsStringSync(titles.join(', '));
  stdout.writeln('All names written to `$file`.');

  // generate 4 names
  for (var i = 0; i < 4; ++i) {
    stdout.writeln(names.next.title);
  }
}
