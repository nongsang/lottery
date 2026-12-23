import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    required this._hintText,
    required this._obscureText,
    required this._controller,
    this._inputType, // nullable 변수이므로 required가 아니다.
  });

  final String _hintText;
  final bool _obscureText;
  final TextEditingController _controller;
  final TextInputType? _inputType; // 입력이 이메일 형태가 아닐 수 있으므로 nullable로 선언

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: TextField(
        keyboardType: _inputType, // 용도에 따라 특정 형태로 설정한다.
        controller: _controller, // 입력한 값을 읽어올 수 있게 해주는 클래스
        obscureText: _obscureText, // 비밀번호 보안기능 사용 여부
        decoration: InputDecoration(
          // 입력 공간 꾸미기
          enabledBorder: OutlineInputBorder(
            // 입력 공간이 활성화 되어 있지만 포커스되어 있지 않는 경우 테두리 스타일
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            // 입력 공간이 활성화 되어 있고, 포커스되어 있는 경우 테두리 스타일
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          fillColor: Colors.grey.shade200, // 입력을 받는 구간의 기본 색
          filled: true,
          hintText: _hintText,
          hintStyle: TextStyle(color: Colors.grey[500]),
        ),
      ),
    );
  }
}
