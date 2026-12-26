import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LottoBall extends StatelessWidget {
  const LottoBall({super.key, required this._assetsSvgsPath});

  final String _assetsSvgsPath;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: SvgPicture.asset(_assetsSvgsPath),
    );
  }
}
