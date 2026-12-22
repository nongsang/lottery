import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({
    super.key,
    required this._width,
    required this._height,
    this._backgroundColor,
    required this._radius,
    this._imagePath,
    this._icon,
  });

  final double _width;
  final double _height;
  final Color? _backgroundColor;
  final double _radius;
  final String? _imagePath;
  final Icon? _icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _width,
      height: _height,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(_radius),
        image: _imagePath != null
            ? DecorationImage(image: AssetImage(_imagePath), fit: BoxFit.fill)
            : null,
      ),
      child: _icon,
    );
  }
}
