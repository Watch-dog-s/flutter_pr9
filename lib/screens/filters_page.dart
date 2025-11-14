import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/allergen.dart';
import '../../models/sort_option.dart';
import '../providers/dish_provider.dart';

class FiltersPage extends ConsumerWidget {
  const FiltersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(filterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Фильтры и сортировка'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Исключить аллергены',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ...Allergen.values.map(
                (a) => CheckboxListTile(
              title: Text(a.label),
              value: filters.excludedAllergens.contains(a),
              onChanged: (checked) {
                final set = Set<Allergen>.from(filters.excludedAllergens);
                if (checked == true) {
                  set.add(a);
                } else {
                  set.remove(a);
                }
                ref.read(filterProvider.notifier).state =
                    filters.copyWith(excludedAllergens: set);
              },
            ),
          ),
          const Divider(height: 32),
          Text(
            'Сортировка по цене',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<SortOption>(
            value: filters.sortOption,
            items: SortOption.values
                .map(
                  (s) => DropdownMenuItem(
                value: s,
                child: Text(s.label),
              ),
            )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              ref.read(filterProvider.notifier).state =
                  filters.copyWith(sortOption: value);
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Применить'),
          ),
        ],
      ),
    );
  }
}
