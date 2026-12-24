import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LottoBall extends StatefulWidget {
  const LottoBall({super.key, required this._assetsSvgsPath});

  final String _assetsSvgsPath;

  @override
  State<LottoBall> createState() => _LottoBallState();
}

class _LottoBallState extends State<LottoBall> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: SvgPicture.asset("_assetsSvgsPath"),
    );
  }
}
