

import 'ingredient.dart';

class Meal {
  // ─── Core fields (available in BOTH summary and detail responses) ─────────

  final String idMeal;
  final String strMeal;
  final String strMealThumb;

  // ─── Detail-only fields (null when loaded from filter.php) ────────────────

  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String? strYoutube;
  final String? strTags;
  final String? strSource;

  /// Parsed ingredient list — empty when loaded from filter.php summary.
  final List<Ingredient> ingredients;

  // ─── Constructor ──────────────────────────────────────────────────────────

  const Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strYoutube,
    this.strTags,
    this.strSource,
    this.ingredients = const [],
  });

  // ─── fromJson ─────────────────────────────────────────────────────────────

  /// Handles BOTH the summary shape (filter.php) and full shape (lookup.php).
  ///
  /// Summary JSON shape:
  /// ```json
  /// { "idMeal": "52772", "strMeal": "Teriyaki Chicken…", "strMealThumb": "https://…" }
  /// ```
  ///
  /// Full JSON shape adds strCategory, strArea, strInstructions, strYoutube,
  /// plus strIngredient1…strIngredient20 / strMeasure1…strMeasure20.
  factory Meal.fromJson(Map<String, dynamic> json) {
    try {
      return Meal(
        idMeal: (json['idMeal'] as String?) ?? '',
        strMeal: (json['strMeal'] as String?) ?? '',
        strMealThumb: (json['strMealThumb'] as String?) ?? '',

        // nullable detail fields — present only in lookup.php response
        strCategory: json['strCategory'] as String?,
        strArea: json['strArea'] as String?,
        strInstructions: json['strInstructions'] as String?,
        strYoutube: json['strYoutube'] as String?,
        strTags: json['strTags'] as String?,
        strSource: json['strSource'] as String?,

        ingredients: _parseIngredients(json),
      );
    } on TypeError catch (e) {
      throw FormatException('Meal.fromJson type error: $e\nRaw JSON: $json');
    }
  }

  // ─── Ingredient parsing system ────────────────────────────────────────────

  /// TheMealDB encodes ingredients as 20 parallel flat string fields.
  /// This static helper zips strIngredient[N] + strMeasure[N] into a typed
  /// [List<Ingredient>], filtering out empty / null pairs.
  ///
  /// Production note: The API uses indices 1–20 (not 0-based).
  static List<Ingredient> _parseIngredients(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];

    for (int i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] as String?) ?? '';
      final measure = (json['strMeasure$i'] as String?) ?? '';

      // Skip rows where both are blank — trailing nulls are common in the API
      if (name.trim().isEmpty) continue;

      ingredients.add(
        Ingredient.fromPair(name: name, measure: measure),
      );
    }

    return List.unmodifiable(ingredients);
  }

  // ─── toJson ───────────────────────────────────────────────────────────────

  /// Serialises back to the TheMealDB-compatible flat structure so that
  /// cached responses can be round-tripped correctly.
  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'idMeal': idMeal,
      'strMeal': strMeal,
      'strMealThumb': strMealThumb,
      'strCategory': strCategory,
      'strArea': strArea,
      'strInstructions': strInstructions,
      'strYoutube': strYoutube,
      'strTags': strTags,
      'strSource': strSource,
    };

    // Re-flatten ingredients back to strIngredient1…20 / strMeasure1…20
    for (int i = 0; i < ingredients.length && i < 20; i++) {
      json['strIngredient${i + 1}'] = ingredients[i].name;
      json['strMeasure${i + 1}'] = ingredients[i].measure;
    }
    // Pad remaining slots with empty strings (API format)
    for (int i = ingredients.length; i < 20; i++) {
      json['strIngredient${i + 1}'] = '';
      json['strMeasure${i + 1}'] = '';
    }

    return json;
  }

  // ─── copyWith ─────────────────────────────────────────────────────────────

  Meal copyWith({
    String? idMeal,
    String? strMeal,
    String? strMealThumb,
    String? strCategory,
    String? strArea,
    String? strInstructions,
    String? strYoutube,
    String? strTags,
    String? strSource,
    List<Ingredient>? ingredients,
  }) =>
      Meal(
        idMeal: idMeal ?? this.idMeal,
        strMeal: strMeal ?? this.strMeal,
        strMealThumb: strMealThumb ?? this.strMealThumb,
        strCategory: strCategory ?? this.strCategory,
        strArea: strArea ?? this.strArea,
        strInstructions: strInstructions ?? this.strInstructions,
        strYoutube: strYoutube ?? this.strYoutube,
        strTags: strTags ?? this.strTags,
        strSource: strSource ?? this.strSource,
        ingredients: ingredients ?? this.ingredients,
      );

  // ─── Computed helpers ─────────────────────────────────────────────────────

  /// True when this Meal was loaded from lookup.php (full detail).
  bool get isFullDetail => strInstructions != null && strInstructions!.isNotEmpty;

  /// YouTube video ID extracted from the full URL, or null.
  String? get youtubeVideoId {
    if (strYoutube == null || strYoutube!.isEmpty) return null;
    try {
      final uri = Uri.parse(strYoutube!);
      return uri.queryParameters['v'];
    } catch (_) {
      return null;
    }
  }

  /// Instructions split into logical paragraphs for display.
  List<String> get instructionSteps {
    if (strInstructions == null) return const [];
    return strInstructions!
        .split('\r\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  // ─── Equality / hashCode ──────────────────────────────────────────────────

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Meal && other.idMeal == idMeal;

  @override
  int get hashCode => idMeal.hashCode;

  @override
  String toString() => 'Meal(id: $idMeal, name: $strMeal)';
}
