import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../models/dish.dart';
import '../../models/allergen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/cart_provider.dart';


class DishDetailsPage extends ConsumerStatefulWidget {
  final Dish dish;

  const DishDetailsPage({super.key, required this.dish});

  @override
  ConsumerState<DishDetailsPage> createState() => _DishDetailsPageState();
}

class _DishDetailsPageState extends ConsumerState<DishDetailsPage> {
  int _servings = 1;

  void _changeServings(int delta) {
    setState(() {
      _servings = (_servings + delta).clamp(1, 10);
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.dish;
    final calories = d.calories * _servings;
    final protein = d.protein * _servings;
    final fat = d.fat * _servings;
    final carbs = d.carbs * _servings;

    return Scaffold(
      appBar: AppBar(
        title: Text(d.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: d.imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    d.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Цена: ${d.price.toStringAsFixed(0)} ₽',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text('Порции:'),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () => _changeServings(-1),
                        icon: const Icon(Icons.remove),
                      ),
                      Text('$_servings'),
                      IconButton(
                        onPressed: () => _changeServings(1),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'КБЖУ на $_servings порц.:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(label: Text('Ккал: $calories')),
                      Chip(label: Text('Б: $protein г')),
                      Chip(label: Text('Ж: $fat г')),
                      Chip(label: Text('У: $carbs г')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Аллергены:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (d.allergens.isEmpty)
                    const Text('Нет аллергенов')
                  else
                    Wrap(
                      spacing: 8,
                      children: d.allergens
                          .map(
                            (a) => Chip(
                          label: Text(a.label),
                        ),
                      )
                          .toList(),
                    ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        ref.read(cartProvider.notifier).addDish(d, _servings);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${d.name} x$_servings добавлено в корзину',
                            ),
                          ),
                        );
                      },
                      child: const Text('Добавить в корзину'),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
