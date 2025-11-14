import 'allergen.dart';

class Dish {
  final String id;
  final String name;
  final String description;
  final double price;
  final int calories;
  final int protein;
  final int fat;
  final int carbs;
  final Set<Allergen> allergens;
  final String imageUrl;

  const Dish({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
    required this.allergens,
    required this.imageUrl,
  });
}
