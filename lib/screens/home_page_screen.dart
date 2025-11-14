import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/dish.dart';
import '../../models/allergen.dart';
import '../providers/dish_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dishes = ref.watch(filteredDishesProvider);
    final filters = ref.watch(filterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Онлайн заказ еды'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pushNamed(context, '/filters'),
                  icon: const Icon(Icons.filter_list),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pushNamed(context, '/profile'),
                  icon: const Icon(Icons.person),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pushNamed(context, '/cart'),
                  icon: const Icon(Icons.shopping_cart),
                ),
              ],
            ),
          ),
        ],

      ),
      body: Column(
        children: [
          if (filters.excludedAllergens.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                spacing: 8,
                children: filters.excludedAllergens
                    .map(
                      (a) => Chip(
                    label: Text('Без ${a.label.toLowerCase()}'),
                  ),
                )
                    .toList(),
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: dishes.length,
              itemBuilder: (context, index) {
                final dish = dishes[index];
                return _DishTile(dish: dish);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DishTile extends StatelessWidget {
  final Dish dish;

  const _DishTile({required this.dish});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: SizedBox(
          width: 64,
          height: 64,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: dish.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) =>
              const Icon(Icons.fastfood_outlined),
            ),
          ),
        ),
        title: Text(dish.name),
        subtitle: Text(
          '${dish.description}\nКалории: ${dish.calories} ккал',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        isThreeLine: true,
        trailing: Text('${dish.price.toStringAsFixed(0)} ₽'),
        onTap: () {
          Navigator.of(context).pushNamed('/dish', arguments: dish);
        },
      ),
    );
  }
}
