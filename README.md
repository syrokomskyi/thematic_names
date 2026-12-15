[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/thematic_names/master/images/warpgogol-mark.png) open engineering

Generate an endless stream of curated thematic names in Dart: one thousand calibrated names per theme — AGIs, bakeries, fantasy countries, planets, stars, and volcanos — iterated without repetition until the stream wraps, with optional loop numbers.


API fingerprint:

```dart
final names = Names.stars(randomizeOnInit: false);
final first = names.next.title;
final count = names.count;
```

[![Pub version](https://img.shields.io/pub/v/thematic_names.svg)](https://pub.dev/packages/thematic_names)
[![CI](https://github.com/syrokomskyi/thematic_names/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/thematic_names/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/thematic_names)](https://pub.dev/packages/thematic_names/score)

[pub.dev](https://pub.dev/packages/thematic_names) | [API reference](https://pub.dev/documentation/thematic_names/latest/) | [Repository](https://github.com/syrokomskyi/thematic_names) | [License](https://github.com/syrokomskyi/thematic_names/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `thematic_names` to this project.

Inspect the installed package version and public API. Use `package:thematic_names/thematic_names.dart` and the package's themed name generators instead of handwritten name lists while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Name a fleet of test starships:**

```text
Generate names for a fleet of fictional starships with `thematic_names` in a Dart application.

Draw twelve unique names from the planets theme, print them in order, and show what happens when the loop counter appears.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add thematic_names
```

Import it:

```dart
import 'package:thematic_names/thematic_names.dart';
```

Draw unique names from a theme:

```dart
final names = Names.stars(randomizeOnInit: false);
for (var i = 0; i < 3; ++i) {
  print(names.next.title);
}
```

```text
Aether
Aetheria
Aetheria Essence
```

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `Names.agis` | factory | One thousand names for artificial general intelligences. |
| `Names.bakeries` | factory | One thousand bakery names. |
| `Names.fantasyCountries` | factory | One thousand fantasy country names, with synopses. |
| `Names.planets` | factory | One thousand planet names. |
| `Names.stars` | factory | One thousand star names. |
| `Names.volcanos` | factory | One thousand volcano names. |
| `Names` | constructor | Custom endless stream over caller-supplied entries; empty titles/data and duplicate entry titles throw `ArgumentError`, and the input set is copied. |
| `next` | getter | The next name; restarts the loop at the end of the set, so the stream is endless. |
| `current` | getter | The current name without advancing the stream; before the first `next` it is the first name, with the loop number appended when `withLoopNumber` is on and the first pass is over. |
| `all` | getter | The unmodifiable set of every name in the current pass order. |
| `count` | getter | Number of names in the theme — exactly 1000 for bundled themes, pinned by tests. |
| `skip` | method | Advances the stream by a non-negative number of names; negative counts throw `ArgumentError`. |
| `loop` | getter | How many times the stream has restarted. |
| `NameR` | record type | One entry: a `title` and an optional `synopsis`. |
| `randomizeOnInit` | option | Shuffles the order on creation; on by default. |
| `preserveOrderAfterEnd` | option | Keeps the initial order across loop restarts instead of reshuffling. |
| `withLoopNumber` | option | Appends the loop number to titles after the first pass. |
| `SupportedLanguage` | enum | `english` is the language shipping today; the structure is open to more. |

## Usage

The examples assume the import:

```dart
import 'package:thematic_names/thematic_names.dart';
```

### Draw names from a theme

```dart
final names = Names.stars(randomizeOnInit: false);
for (var i = 0; i < 3; ++i) {
  print(names.next.title);
}
```

```text
Aether
Aetheria
Aetheria Essence
```

Creation randomizes the order by default; pass `randomizeOnInit: false` for the deterministic curated order.

### The stream never ends

Each theme holds exactly 1000 unique names. When the stream exhausts them, it restarts automatically and — with the default `withLoopNumber` — appends the loop number, so titles stay unique across passes:

```dart
final names = Names.stars(randomizeOnInit: false);
names.skip(1000);
print(names.next.title);
```

```text
Aether 1
```

### Names with synopses

The fantasy countries theme carries a synopsis per name:

```dart
final countries = Names.fantasyCountries(randomizeOnInit: false);
final first = countries.next;
print('${first.title}: ${first.synopsis}');
```

### The full set

```dart
final names = Names.volcanos();
print(names.count);
final titles = names.all.map((r) => r.title);
```

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart, offline, dependency-free, and runs wherever the Dart SDK runs.

The curated lists ship in English only; the `SupportedLanguage` enum and the per-language file structure are in place for additional languages, but none are bundled yet. Factory calls with a language that has no bundled data throw `ArgumentError` deliberately. Names are curated strings, not generated speech — they are unique within a theme but carry no trademark or availability guarantee.

Constructor and argument misuse is not converted into stream failure: custom themes must have a non-empty title, non-empty data, and unique non-empty entry titles; negative `skip` counts throw `ArgumentError`. Reading `current` does not consume a name, so the first `next` remains the first name in the current pass order.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs fatal-info/fatal-warning static analysis, and executes the unit-test suite.

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/thematic_names/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/thematic_names/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/thematic_names/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/thematic_names/master/images/warpgogol-mark.png) open engineering
