import 'package:flutter/material.dart';

import 'package:lottery/screens/login_page.dart';
import 'package:lottery/responsive/breakpoint.dart';
import 'package:lottery/responsive/responsive_center.dart';

class Layout extends StatelessWidget {
  const Layout({super.key, required this._title});

  final String _title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: ResponsiveCenter(
        maxContentWidth: Breakpoint.deskTop,
        padding: EdgeInsets.all(16),
        child: LoginPage(title: _title),
      ),
    );
  }
}
