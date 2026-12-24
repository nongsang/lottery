import 'package:flutter/material.dart';
import 'package:lottery/services/random_draw_service.dart';

import 'dart:math';

class LottoPage extends StatefulWidget {
  const LottoPage({super.key});

  @override
  State<LottoPage> createState() => _LottoPageState();
}

class _LottoPageState extends State<LottoPage> {
  List<int> pickedNumbers = const [];
  final Random random = Random();

  void _createNumbers() {
    setState(() {
      pickedNumbers = randomDraw(random, min: 1, max: 46, count: 6);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("로또"),
        ),
        body: ListView.separated(
          itemBuilder: (BuildContext context, int index) {
            return Padding(padding: EdgeInsets.all(12));
          },
          separatorBuilder: (BuildContext context, int index) {
            return Divider(color: Colors.grey, thickness: 0.5);
          },
          itemCount: pickedNumbers.length,
        ),
      ),
    );
  }
}
