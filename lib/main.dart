import 'package:flutter/material.dart';
import 'package:mrlar505/homepage.dart';
import 'package:mrlar505/product_page.dart';
import 'package:mrlar505/developer_page.dart';
import 'package:mrlar505/app_drawer.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Midterm Keosomdeth',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(title: 'Home'),
        '/product': (context) => const ProductPage(title: 'Product'),
        '/developer': (context) => const DeveloperPage(title: 'Developer'),
      },
    );
  }
}