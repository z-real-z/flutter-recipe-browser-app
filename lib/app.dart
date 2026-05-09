import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/category_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/search_screen.dart';

class LumiereApp extends StatelessWidget {
  const LumiereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lumière',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),

      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/category': (_) => const CategoryScreen(),
        '/detail': (_) => const DetailScreen(),
        '/search': (_) => const SearchScreen(),
      },
    );
  }
}