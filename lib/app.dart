import 'package:flutter/material.dart';
import 'package:flutter_pr9/screens/cart_page.dart';
import 'package:flutter_pr9/screens/dish_detail_page.dart';
import 'package:flutter_pr9/screens/filters_page.dart';
import 'package:flutter_pr9/screens/home_page_screen.dart';
import 'package:flutter_pr9/screens/login_page_Screen.dart';
import 'package:flutter_pr9/screens/profile_page.dart';
import 'models/dish.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Order',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.orange,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/filters': (context) => const FiltersPage(),
        '/profile': (context) => const ProfilePage(),
        '/dish': (context) {
          final dish = ModalRoute.of(context)!.settings.arguments as Dish;
          return DishDetailsPage(dish: dish);
        },
        '/cart': (context) => const CartPage(),
      },
    );
  }
}
