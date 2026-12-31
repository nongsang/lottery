import 'package:flutter/material.dart';
import 'package:lottery/responsive/breakpoint.dart';
import 'package:lottery/responsive/responsive_center.dart';
import 'package:lottery/screens/lotto_page.dart';

class LayoutLotto extends StatelessWidget {
  const LayoutLotto({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: ResponsiveCenter(
        maxContentWidth: Breakpoint.deskTop,
        padding: EdgeInsets.all(16),
        child: LottoPage(),
      ),
    );
  }
}
