import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/profile_provider.dart';
import '../providers/dish_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль пользователя'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              'Личные данные',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: profile.name,
              decoration: const InputDecoration(
                labelText: 'Имя',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                ref.read(profileProvider.notifier).state =
                    profile.copyWith(name: v.trim());
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: profile.email,
              decoration: const InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              onChanged: (v) {
                ref.read(profileProvider.notifier).state =
                    profile.copyWith(email: v.trim());
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: profile.address,
              decoration: const InputDecoration(
                labelText: 'Адрес доставки',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                ref.read(profileProvider.notifier).state =
                    profile.copyWith(address: v.trim());
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: profile.phone,
              decoration: const InputDecoration(
                labelText: 'Телефон',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              onChanged: (v) {
                ref.read(profileProvider.notifier).state =
                    profile.copyWith(phone: v.trim());
              },
            ),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Профиль сохранён')),
                );
              },
              child: const Text('Сохранить'),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                // Сброс состояния при выходе
                ref.invalidate(profileProvider);
                ref.invalidate(filterProvider);

                // Очистка навигационного стека (маршрутная навигация)
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/', (route) => false);
              },
              child: const Text('Выйти из аккаунта'),
            ),
          ],
        ),
      ),
    );
  }
}
