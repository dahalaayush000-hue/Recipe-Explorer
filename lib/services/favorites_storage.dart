import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// Saves favorite meals on the device, so they are still there after the app is closed.
// Screens never use shared_preferences directly, they only call these 3 methods.
class FavoritesStorage {
  static const String _key = 'favorites'; // the name the list is saved under

  //----------- LOAD ALL SAVED FAVORITES
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance(); // open the device storage
    final List<String> saved = prefs.getStringList(_key) ?? []; // null the first time, so use []

    //each saved text is one meal as JSON, turn it back into a Meal object
    return saved
        .map((text) => Meal.fromJson(jsonDecode(text) as Map<String, dynamic>))
        .toList();
  }

  //----------- CHECK IF ONE MEAL IS ALREADY A FAVORITE
  Future<bool> isFavorite(String id) async {
    final favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == id); // true if at least one meal has this id
  }

  //----------- ADD THE MEAL IF IT IS NOT SAVED, REMOVE IT IF IT IS
  Future<void> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await loadFavorites();

    if (favorites.any((saved) => saved.id == meal.id)) {
      favorites.removeWhere((saved) => saved.id == meal.id); // already saved, so remove it
    } else {
      favorites.add(meal); // not saved yet, so add it
    }

    //turn every meal into JSON text and save the whole list again
    final List<String> texts = favorites.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_key, texts);
  }
}