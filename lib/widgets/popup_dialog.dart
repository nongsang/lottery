import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PopupDialog extends StatelessWidget {
  const PopupDialog({
    super.key,
    required this._title,
    required this._numbers,
    required this._lottieAssetPath,
  });

  final String _title;
  final String _numbers;
  final String _lottieAssetPath;

  @override
  Widget build(BuildContext context) {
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
                "$_title번째 당첨번호",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                _numbers,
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
                child: Lottie.asset(_lottieAssetPath),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
                child: const Text("닫기"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
