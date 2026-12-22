import 'package:flutter/material.dart';

class LottoPage extends StatefulWidget {
  const LottoPage({super.key});

  @override
  State<LottoPage> createState() => _LottoPageState();
}

class _LottoPageState extends State<LottoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("로또 앱")),
      body: const SafeArea(child: Center(child: Text("로또 페이지 입니다."))),
    );
  }
}
