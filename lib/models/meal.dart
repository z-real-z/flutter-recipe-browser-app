

import 'ingredient.dart';

class Meal {
  

  final String idMeal;
  final String strMeal;
  final String strMealThumb;

  

  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String? strYoutube;
  final String? strTags;
  final String? strSource;

  
  final List<Ingredient> ingredients;

  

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

  


  

  factory Meal.fromJson(Map<String, dynamic> json) {
    try {
      return Meal(
        idMeal: (json['idMeal'] as String?) ?? '',
        strMeal: (json['strMeal'] as String?) ?? '',
        strMealThumb: (json['strMealThumb'] as String?) ?? '',

        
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

  


  static List<Ingredient> _parseIngredients(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];

    for (int i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] as String?) ?? '';
      final measure = (json['strMeasure$i'] as String?) ?? '';

      
      if (name.trim().isEmpty) continue;

      ingredients.add(
        Ingredient.fromPair(name: name, measure: measure),
      );
    }

    return List.unmodifiable(ingredients);
  }

  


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

    
    for (int i = 0; i < ingredients.length && i < 20; i++) {
      json['strIngredient${i + 1}'] = ingredients[i].name;
      json['strMeasure${i + 1}'] = ingredients[i].measure;
    }
    
    for (int i = ingredients.length; i < 20; i++) {
      json['strIngredient${i + 1}'] = '';
      json['strMeasure${i + 1}'] = '';
    }

    return json;
  }

  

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

  

  
  bool get isFullDetail => strInstructions != null && strInstructions!.isNotEmpty;

  
  String? get youtubeVideoId {
    if (strYoutube == null || strYoutube!.isEmpty) return null;
    try {
      final uri = Uri.parse(strYoutube!);
      return uri.queryParameters['v'];
    } catch (_) {
      return null;
    }
  }

  
  List<String> get instructionSteps {
    if (strInstructions == null) return const [];
    return strInstructions!
        .split('\r\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Meal && other.idMeal == idMeal;

  @override
  int get hashCode => idMeal.hashCode;

  @override
  String toString() => 'Meal(id: $idMeal, name: $strMeal)';
}
