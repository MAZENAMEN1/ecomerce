import 'package:day4_application_1/cart_screen.dart';
import 'package:day4_application_1/favorite_Screen.dart';
import 'package:day4_application_1/home_screen.dart';
import 'package:day4_application_1/navigation_screen.dart';
import 'package:day4_application_1/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => SplashScreen(),
        HomeScreen.id: (context) => HomeScreen(),
        CartScreen.id: (context) => CartScreen(),
        FavoriteScreen.id: (context) => FavoriteScreen(),
        NavigationScreen.id:(context)=>NavigationScreen(),
      },
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      // home: NavigationScreen(),
    );
  }
}
