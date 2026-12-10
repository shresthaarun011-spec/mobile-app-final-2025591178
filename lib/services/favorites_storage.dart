import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'favorites';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((item) => Meal.fromJson(jsonDecode(item))).toList();
  }

  Future<void> _save(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, raw);
  }

  Future<bool> isFavorite(String id) async {
    final favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == id);
  }

  // Adds the meal if it is not saved, removes it if it is.
  // Returns true if the meal is a favorite after the change.
  Future<bool> toggle(Meal meal) async {
    final favorites = await loadFavorites();
    final exists = favorites.any((m) => m.id == meal.id);
    if (exists) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }
    await _save(favorites);
    return !exists;
  }
}