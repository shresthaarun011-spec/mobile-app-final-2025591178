import 'package:flutter_test/flutter_test.dart';
import 'package:recipehub/models/meal.dart';

void main() {
  test('Meal.fromJson keeps only non-empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Test Meal',
      'strMealThumb': 'https://example.com/test.jpg',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': '',
      'strMeasure2': '',
      'strIngredient3': null,
      'strMeasure3': null,
    });
    expect(meal.ingredients, ['3/4 cup soy sauce']);
  });

  test('Meal.fromJson handles missing fields without crashing', () {
    final meal = Meal.fromJson({});
    expect(meal.name, '');
    expect(meal.ingredients, isEmpty);
  });
}