
class Ingredient {
  

  final String name;
  final String measure;

  

  const Ingredient({
    required this.name,
    required this.measure,
  });

  


  factory Ingredient.fromPair({
    required String name,
    required String measure,
  }) =>
      Ingredient(name: name.trim(), measure: measure.trim());

  Map<String, dynamic> toJson() => {
        'name': name,
        'measure': measure,
      };

  

  Ingredient copyWith({String? name, String? measure}) => Ingredient(
        name: name ?? this.name,
        measure: measure ?? this.measure,
      );

  

  
  String get thumbnailUrl =>
      'https://www.themealdb.com/images/ingredients/${Uri.encodeComponent(name)}-Small.png';

  @override
  String toString() => 'Ingredient(name: $name, measure: $measure)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Ingredient &&
          other.name == name &&
          other.measure == measure;

  @override
  int get hashCode => Object.hash(name, measure);
}
