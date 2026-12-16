# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.0.1

### Changed

- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Made custom-theme validation deliberate: empty titles/data, duplicate entry titles, unsupported language codes, and negative skip counts are rejected explicitly.
- Caller-owned input sets are copied.
- Iteration state is private and `current` is non-consuming, so reading it no longer changes which name the first `next` returns.

### Fixed

- Corrected the principle-test length oracle and added unique-title coverage.
- Removed the unused `json_annotation` dev dependency, moved example output to `_output`, and made CI analysis strict.

## 0.4.3

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.4.2

### Docs

- Iterated on README presentation, badges, curated links, and contribution guidance.

### CI/Infra

- Added GitHub CI, documented semver compatibility, and upgraded dependencies.

## 0.4.1

### Docs

- Added names to README and updated the example.

## 0.4.0

### Added

- Added `withLoopNumber` to control whether a number is displayed after going through the entire 1000-name cycle.

### Changed

- Empty `synopses` strings were replaced with null.

## 0.3.0

### Breaking

- Renamed `NameR.name` to `NameR.title`.

### Docs

- Updated README and example.

## 0.2.1

### Added

- Shared the `NameR` type.

## 0.2.0

### Added

- Introduced fantasy country names with synopses.
- Added naming principles for length, minimum word size, and discouraged leading directional/comparative words.
- Introduced `Names.skip(n)`.

### Docs

- Updated README and added an example README.

### CI/Infra

- Upgraded dependencies.

## 0.1.1

### Docs

- Updated README.

### CI/Infra

- Upgraded dependencies.

## 0.1.0

### Added

- Initial release.
