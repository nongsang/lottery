import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  final String _assetsPath = "assets/";
  final String _assetsSvgsPath = "svgs/";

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
              List<String> svgsPaths = [
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][0]}.svg",
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][1]}.svg",
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][2]}.svg",
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][3]}.svg",
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][4]}.svg",
                "$_assetsPath$_assetsSvgsPath${listPickedNumbers[index][5]}.svg",
              ];
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[0]),
                  ),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[1]),
                  ),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[2]),
                  ),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[3]),
                  ),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[4]),
                  ),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: SvgPicture.asset(svgsPaths[5]),
                  ),
                ],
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
