import 'package:flutter/material.dart';
import 'package:lottery/layout.dart';
import 'package:lottery/screens/lotto_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lotto',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const LottoPage(),
      //const Layout(title: 'Lotto'),
    );
  }
}
