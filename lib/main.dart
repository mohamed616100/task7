import 'package:ass7/home/views/home_view.dart';
import 'package:ass7/main_view/views/main_view.dart';
import 'package:ass7/product_detiels/views/product_detiels_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:MainView(),
    );
  }
}
