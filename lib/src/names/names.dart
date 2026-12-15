import 'name_r.dart';
import 'supported_language.dart';
import 'agis/names.dart' as agis;
import 'bakeries/names.dart' as bakeries;
import 'fantasy_countries/names.dart' as fantasy_countries;
import 'planets/names.dart' as planet;
import 'stars/names.dart' as stars;
import 'volcanos/names.dart' as volcano;

/// Entrance point for generate names.
class Names {
  /// Generate names for artificial general intelligence (AGIs).
  factory Names.agis({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        agis.title,
        agis.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Generate names for bakeries.
  factory Names.bakeries({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        bakeries.title,
        bakeries.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Generate names with synopses for fantasy countries.
  factory Names.fantasyCountries({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        fantasy_countries.title,
        fantasy_countries.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Generate names for planets.
  factory Names.planets({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        planet.title,
        planet.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Generate names for stars.
  factory Names.stars({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        stars.title,
        stars.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Generate names for volcanos.
  factory Names.volcanos({
    SupportedLanguage languageCode = SupportedLanguage.english,
    bool randomizeOnInit = true,
    bool preserveOrderAfterEnd = true,
    bool withLoopNumber = true,
  }) =>
      _localized(
        volcano.title,
        volcano.names,
        languageCode,
        randomizeOnInit: randomizeOnInit,
        preserveOrderAfterEnd: preserveOrderAfterEnd,
        withLoopNumber: withLoopNumber,
      );

  /// Creates a custom endless stream over [data].
  ///
  /// The title and every entry title must be non-empty, [data] must not be
  /// empty, and entry titles must be unique. Invalid input throws
  /// [ArgumentError].
  Names(
    this.title,
    Set<NameR> data, {
    this.randomizeOnInit = true,
    this.preserveOrderAfterEnd = true,
    this.withLoopNumber = true,
  }) {
    if (title.trim().isEmpty) {
      throw ArgumentError.value(title, 'title', 'must not be empty');
    }
    if (data.isEmpty) {
      throw ArgumentError.value(data, 'data', 'must contain at least one name');
    }

    final titles = <String>{};
    for (final name in data) {
      if (name.title.trim().isEmpty) {
        throw ArgumentError.value(
          name.title,
          'data',
          'entry titles must not be empty',
        );
      }
      if (!titles.add(name.title)) {
        throw ArgumentError.value(
          name.title,
          'data',
          'entry titles must be unique',
        );
      }
    }

    _data = List<NameR>.of(data, growable: false);
    if (randomizeOnInit) {
      _data.shuffle();
    }
  }

  static Names _localized(
    Map<SupportedLanguage, String> titles,
    Map<SupportedLanguage, Set<NameR>> names,
    SupportedLanguage languageCode, {
    required bool randomizeOnInit,
    required bool preserveOrderAfterEnd,
    required bool withLoopNumber,
  }) {
    final title = titles[languageCode];
    final data = names[languageCode];
    if (title == null || data == null) {
      throw ArgumentError.value(
        languageCode,
        'languageCode',
        'no names are bundled for this language',
      );
    }

    return Names(
      title,
      data,
      randomizeOnInit: randomizeOnInit,
      preserveOrderAfterEnd: preserveOrderAfterEnd,
      withLoopNumber: withLoopNumber,
    );
  }

  /// Title of this set.
  final String title;

  /// Ordered names in the current pass.
  late final List<NameR> _data;

  /// Shuffle the names after create an object or reinitialize it.
  /// See [preserveOrderAfterEnd].
  final bool randomizeOnInit;

  /// Preserve initialized order of the names when have reached the end of
  /// the name list.
  /// Has no effect when [randomizeOnInit] == `false`.
  final bool preserveOrderAfterEnd;

  /// Add a number to title after getting all name set.
  final bool withLoopNumber;

  /// All names by created theme.
  /// See the factories.
  Set<NameR> get all => Set.unmodifiable(_data);

  /// Count of names for created theme.
  /// Curated themes always equal 1000.
  int get count => _data.length;

  /// Next name. Infinity list.
  NameR get next {
    if (_index + 1 >= _data.length) {
      _restartPass();
    }

    ++_index;
    return current;
  }

  /// Current name without advancing the stream.
  ///
  /// Before the first [next], this is the first name in the current pass.
  NameR get current {
    final r = _data[_index < 0 ? 0 : _index];
    return (
      title: _loop == 0 || !withLoopNumber ? r.title : '${r.title} $_loop',
      synopsis: r.synopsis,
    );
  }

  /// Skip [n] names. Infinity list.
  ///
  /// Throws [ArgumentError] when [n] is negative.
  void skip(int n) {
    if (n < 0) {
      throw ArgumentError.value(n, 'n', 'must not be negative');
    }
    for (var i = 0; i < n; ++i) {
      next;
    }
  }

  /// First name in the current pass order.
  NameR get firstFromAll => _data.first;

  /// Last name in the current pass order.
  NameR get lastFromAll => _data.last;

  void _restartPass() {
    ++_loop;
    if (randomizeOnInit && !preserveOrderAfterEnd) {
      _data.shuffle();
    }
    _index = -1;
  }

  // The zero-based position in the current pass, or -1 before the first draw.
  int _index = -1;

  // How many times did we go through the all names.
  int _loop = 0;
  int get loop => _loop;

  @override
  String toString() => '$title: ${all.join(", ")}';
}
