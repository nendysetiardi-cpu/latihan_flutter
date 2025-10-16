import 'package:flutter/material.dart';
import 'package:latihan/latihan/text_box.dart'; // pastikan path sesuai folder kamu

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextBoxPage(),
    );
  }
}