
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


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

        ],
      ),
    );
  }
}

