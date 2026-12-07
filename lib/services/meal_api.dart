import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import 'meal_exception.dart';

// All calls to TheMealDB are here. Screens never build URLs themselves.
class MealApi {
  static const String _host = 'www.themealdb.com';

  // Home screen: all meal categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _get('/api/json/v1/1/categories.php', null);
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  // Meal list screen: meals in one category, e.g. "Seafood".
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('/api/json/v1/1/filter.php', {'c': category});
    return _mealsFrom(data);
  }

  // Search screen: meals whose name matches the text.
  Future<List<Meal>> searchMeals(String text) async {
    final data = await _get('/api/json/v1/1/search.php', {'s': text});
    return _mealsFrom(data);
  }

  // Detail screen: the full recipe of one meal.
  Future<Meal> fetchMealDetail(String id) async {
    final data = await _get('/api/json/v1/1/lookup.php', {'i': id});
    final meals = _mealsFrom(data);
    if (meals.isEmpty) {
      throw const MealException('Recipe not found.');
    }
    return meals.first;
  }

  // Turns data['meals'] into a list of Meal objects.
  // The API sends null (not an empty list) when nothing is found, so we use [] instead.
  List<Meal> _mealsFrom(Map<String, dynamic> data) {
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  // Sends one GET request and returns the decoded JSON.
  // Every error becomes a MealException with a friendly message for the screen.
  Future<Map<String, dynamic>> _get(
      String path, Map<String, String>? query) async {
    final Uri url = Uri.https(_host, path, query);

    final http.Response response;
    try {
      response = await http.get(url).timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw const MealException('The recipe server is too slow. Please try again.');
    } catch (_) {
      throw const MealException('No internet connection. Please check your network.');
    }

    if (response.statusCode != 200) {
      throw MealException('Server error (${response.statusCode}). Please try again.');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}