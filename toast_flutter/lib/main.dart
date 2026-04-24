import 'package:flutter/material.dart';
import 'page/beranda_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LinkedIn UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: BerandaPage(),
    );
  }
}