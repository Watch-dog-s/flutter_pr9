import 'dish.dart';

class CartItem {
  final Dish dish;
  final int count;

  const CartItem({
    required this.dish,
    required this.count,
  });

  CartItem copyWith({Dish? dish, int? count}) {
    return CartItem(
      dish: dish ?? this.dish,
      count: count ?? this.count,
    );
  }
}
