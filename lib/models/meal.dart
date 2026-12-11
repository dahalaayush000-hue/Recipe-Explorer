class Meal {
  //cosntructor
  const Meal({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
  });
  //that is the data that one meal holds.
  final String id;
  final String title;
  final String imageUrl;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients; // list of ingredients for the meal

  //It turns a meal from API into meal object
  factory Meal.fromJson(Map<String, dynamic> json) {
    //factory constructor can hold loop .
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'] as String?; //means as string or null because some ingredients may be null or empty.
      final measure = json['strMeasure$i'] as String?;
      if (ingredient != null && ingredient.trim().isNotEmpty) {
        // check if the ingredient is not null and not empty after removing spaces.
        ingredients.add(
          '${measure?.trim() ?? ''} ${ingredient.trim()}'.trim(),// trims extra spaces from the API, e.g. "100g Sugar"
        ); //example: "1 cup sugar" or "sugar" if measure is null.
      }
    }

    // Create the Meal: each field from the JSON, or '' if missing, plus the ingredients list from the loop.
    return Meal(
      id: json['idMeal'] as String? ?? '',
      title: json['strMeal'] as String? ?? '',
      imageUrl: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      ingredients: ingredients,
    );
  }

  //It turns a meal object back into a map, so it can be saved as text in shared_preferences.
  //We use the same keys as the API, so Meal.fromJson can read it back later.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': title,
      'strMealThumb': imageUrl,
    };
  }
}
