import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../providers/cart_provider.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    final totalPrice = cart.fold<double>(
        0, (sum, item) => sum + item.dish.price * item.count);

    final totalCalories = cart.fold<int>(
        0, (sum, item) => sum + item.dish.calories * item.count);
    final totalProtein = cart.fold<int>(
        0, (sum, item) => sum + item.dish.protein * item.count);
    final totalFat =
    cart.fold<int>(0, (sum, item) => sum + item.dish.fat * item.count);
    final totalCarbs =
    cart.fold<int>(0, (sum, item) => sum + item.dish.carbs * item.count);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Корзина'),
      ),
      body: cart.isEmpty
          ? const Center(child: Text('Корзина пуста'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return _CartTile(item: item);
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Итого:',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text('Цена: ${totalPrice.toStringAsFixed(0)} ₽'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: Text('Ккал: $totalCalories')),
                    Chip(label: Text('Б: $totalProtein г')),
                    Chip(label: Text('Ж: $totalFat г')),
                    Chip(label: Text('У: $totalCarbs г')),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                          Text('Заказ оформлен! Спасибо за покупку!'),
                        ),
                      );
                      ref.read(cartProvider.notifier).clear();
                    },
                    child: const Text('Оформить заказ'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _CartTile extends ConsumerWidget {
  final dynamic item;

  const _CartTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: SizedBox(
          width: 64,
          height: 64,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: item.dish.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(item.dish.name),
        subtitle: Text('Количество: ${item.count}'),
        trailing: Text('${(item.dish.price * item.count).toStringAsFixed(0)} ₽'),
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => _CartItemEditor(item: item),
          );
        },
      ),
    );
  }
}

class _CartItemEditor extends ConsumerStatefulWidget {
  final dynamic item;

  const _CartItemEditor({required this.item});

  @override
  ConsumerState<_CartItemEditor> createState() => _CartItemEditorState();
}

class _CartItemEditorState extends ConsumerState<_CartItemEditor> {
  late int count;

  @override
  void initState() {
    super.initState();
    count = widget.item.count;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.item.dish.name,
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => setState(() => count--),
                icon: const Icon(Icons.remove),
              ),
              Text('$count'),
              IconButton(
                onPressed: () => setState(() => count++),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              ref
                  .read(cartProvider.notifier)
                  .updateCount(widget.item.dish.id, count);
              Navigator.pop(context);
            },
            child: const Text('Обновить'),
          ),
        ],
      ),
    );
  }
}
