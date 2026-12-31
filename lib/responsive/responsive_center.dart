import 'package:flutter/material.dart';

class ResponsiveCenter extends StatelessWidget {
  const ResponsiveCenter({
    super.key,
    required this._maxContentWidth,
    required this._padding,
    required this._child,
  });

  final double _maxContentWidth;
  final EdgeInsetsGeometry _padding;
  final Widget _child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _maxContentWidth),
        child: Padding(padding: _padding, child: _child),
      ),
    );
  }
}
