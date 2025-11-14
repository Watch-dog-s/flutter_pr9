import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/dish.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addDish(Dish dish, int count) {
    final existing = state.indexWhere((x) => x.dish.id == dish.id);
    if (existing == -1) {
      state = [...state, CartItem(dish: dish, count: count)];
    } else {
      final item = state[existing];
      final updated = item.copyWith(count: item.count + count);
      final newState = [...state];
      newState[existing] = updated;
      state = newState;
    }
  }

  void removeDish(String id) {
    state = state.where((x) => x.dish.id != id).toList();
  }

  void updateCount(String id, int newCount) {
    final index = state.indexWhere((x) => x.dish.id == id);
    if (index == -1) return;
    if (newCount <= 0) {
      removeDish(id);
      return;
    }

    final updated = state[index].copyWith(count: newCount);
    final newState = [...state];
    newState[index] = updated;
    state = newState;
  }

  void clear() {
    state = [];
  }
}
