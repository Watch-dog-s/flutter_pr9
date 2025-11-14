import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dish.dart';
import '../models/allergen.dart';
import '../models/sort_option.dart';
import 'filter_state.dart';



final dishesProvider = Provider<List<Dish>>((ref) {
  return const [
    Dish(
      id: 'pizza_margherita',
      name: 'Пицца Маргарита',
      description: 'Традиционная пицца с томатным соусом и моцареллой.',
      price: 499,
      calories: 720,
      protein: 28,
      fat: 24,
      carbs: 92,
      allergens: {Allergen.gluten, Allergen.lactose},
      imageUrl: 'https://cdn-icons-png.flaticon.com/512/6978/6978255.png',
    ),
    Dish(
      id: 'chicken_salad',
      name: 'Бургер с курицей',
      description: 'Куриная котлета, салат, кетчуп.',
      price: 350,
      calories: 320,
      protein: 26,
      fat: 10,
      carbs: 24,
      allergens: {Allergen.lactose},
      imageUrl: 'https://cdn-icons-png.flaticon.com/512/1046/1046784.png'
      ,
    ),
    Dish(
      id: 'vegan_bowl',
      name: 'Какао',
      description: 'Вкусное шоколадное какао',
      price: 420,
      calories: 480,
      protein: 18,
      fat: 16,
      carbs: 62,
      allergens: {Allergen.soy},
      imageUrl:
      'https://cdn-icons-png.flaticon.com/512/7653/7653704.png',
    ),
    Dish(
      id: 'shrimp_pasta',
      name: 'Бургер с говядиной',
      description: 'Бургер с говядиной сыром и фирменным соусом.',
      price: 590,
      calories: 680,
      protein: 32,
      fat: 28,
      carbs: 74,
      allergens: {Allergen.gluten, Allergen.lactose, Allergen.seafood},
      imageUrl:
      'https://cdn-icons-png.flaticon.com/512/3075/3075977.png'
      ,
    ),
    Dish(
      id: 'peanut_brownie',
      name: 'Кофе',
      description: 'Кофе каппучино 0.5 л.',
      price: 270,
      calories: 410,
      protein: 6,
      fat: 22,
      carbs: 46,
      allergens: {Allergen.gluten, Allergen.nuts},
      imageUrl:
      'https://cdn-icons-png.flaticon.com/512/2202/2202750.png',
    ),
  ];
});



final filterProvider = StateProvider<FilterState>((ref) {
  return const FilterState();
});


final filteredDishesProvider = Provider<List<Dish>>((ref) {
  final dishes = ref.watch(dishesProvider);
  final filters = ref.watch(filterProvider);

  var result = dishes.where((dish) {
    if (filters.excludedAllergens.isEmpty) return true;
    final hasForbidden =
    dish.allergens.any((a) => filters.excludedAllergens.contains(a));
    return !hasForbidden;
  }).toList();

  switch (filters.sortOption) {
    case SortOption.priceAsc:
      result.sort((a, b) => a.price.compareTo(b.price));
      break;
    case SortOption.priceDesc:
      result.sort((a, b) => b.price.compareTo(a.price));
      break;
    case SortOption.none:
      break;
  }

  return result;
});
