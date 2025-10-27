import 'package:flutter/material.dart';
import 'package:bottomnavbar/screens/home_page.dart'; // Impor home_page.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        // Kita tidak lagi memerlukan tema bottomSheet khusus
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
