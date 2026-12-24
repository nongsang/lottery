import 'package:flutter/material.dart';
import 'package:lottery/services/random_draw_service.dart';

import 'dart:math';

class LottoPage extends StatefulWidget {
  const LottoPage({super.key});

  @override
  State<LottoPage> createState() => _LottoPageState();
}

class _LottoPageState extends State<LottoPage> {
  List<List<int>> listPickedNumbers = [];
  final Random random = Random();

  void _createLottoryNumbers() {
    setState(() {
      listPickedNumbers.add(randomDraw(random, min: 1, max: 45, count: 6));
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
        body: Center(
          child: ListView.separated(
            padding: const EdgeInsets.all(8),
            itemBuilder: (BuildContext context, int index) {
              return SizedBox(
                child: Text(
                  listPickedNumbers[index].toString(),
                  style: const TextStyle(color: Colors.red),
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Divider(color: Colors.grey, thickness: 0.5);
            },
            itemCount: listPickedNumbers.length,
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _createLottoryNumbers();
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
