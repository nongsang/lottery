import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottery/services/random_draw_service.dart';
import 'package:lottery/widgets/lotto_ball.dart';
import 'package:lottie/lottie.dart';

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

      return;
    }

    setState(() {
      listPickedNumbers.add(randomDraw(random, min: 1, max: 45, count: 6));
    });
  }

  void _showPopup(BuildContext context, String title, String numbers) {
    showDialog(
      context: context,
      builder: ((context) {
        return Dialog(
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 380,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            padding: const EdgeInsets.all(16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$title번째 당첨번호",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    numbers,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 50),
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: Lottie.asset(
                      "$_assetsPath${_assetsLottiesPath}cat.json",
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(200, 50),
                    ),
                    child: const Text("닫기"),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text(
            "로또",
            style: TextStyle(fontFamily: "HiMelody", fontSize: 35),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemBuilder: (BuildContext context, int index) {
                    final int currIndex = index + 1;

                    // 숫자 리스트 뽑아오기
                    final List<int> listpickedNumber = listPickedNumbers[index];

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Center(
                        child: Text(
                          "$currIndex번째 추첨 번호",
                          style: TextStyle(
                            fontFamily: "NanumGothic",
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      subtitle: Scrollbar(
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                listpickedNumber.length,
                                (i) => LottoBall(
                                  assetsSvgsPath:
                                      // 인덱스 숫자에 맞는 에셋 경로 리스트를 넣어서 위젯 생성
                                      "$_assetsPath$_assetsSvgsPath${listpickedNumber[i]}.svg",
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          _showPopup(
                            context,
                            currIndex.toString(),
                            listpickedNumber.toString(),
                          );
                        },
                        icon: Icon(Icons.summarize_outlined, size: 30),
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return Divider(color: Colors.grey, thickness: 0.5);
                  },
                  itemCount: listPickedNumbers.length,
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
