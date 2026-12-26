import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottery/services/random_draw_service.dart';

import 'dart:math';

import 'package:lottery/widgets/lotto_ball.dart';
import 'package:lottie/lottie.dart';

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
  final String _assetsLottiesPath = "lotties/";

  void _createLottoryNumbers() {
    if (listPickedNumbers.length >= 15) {
      Fluttertoast.showToast(
        msg: "15번 까지만 생성 가능합니다.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
    }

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
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            // Center의 제약은 Column만
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Scrollbar(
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
                          LottoBall(assetsSvgsPath: svgsPaths[0]),
                          LottoBall(assetsSvgsPath: svgsPaths[1]),
                          LottoBall(assetsSvgsPath: svgsPaths[2]),
                          LottoBall(assetsSvgsPath: svgsPaths[3]),
                          LottoBall(assetsSvgsPath: svgsPaths[4]),
                          LottoBall(assetsSvgsPath: svgsPaths[5]),
                        ],
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return Divider(color: Colors.grey, thickness: 0.5);
                    },
                    itemCount: listPickedNumbers.length,
                  ),
                ),
              ),
              SizedBox(
                width: 150,
                height: 150,
                child: Lottie.asset(
                  "$_assetsPath${_assetsLottiesPath}cat.json",
                ),
              ),
            ],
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
