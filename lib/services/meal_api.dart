import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }
    final data = jsonDecode(response.body);
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = '$baseUrl/filter.php?c=${Uri.encodeQueryComponent(category)}';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal?> fetchMealDetail(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load meal');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null || list.isEmpty) return null;
    return Meal.fromJson(list.first);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final url = '$baseUrl/search.php?s=${Uri.encodeQueryComponent(query)}';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    // When nothing matches, the API returns {"meals": null}
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal?> fetchRandomMeal() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load random meal');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null || list.isEmpty) return null;
    return Meal.fromJson(list.first);
  }
}