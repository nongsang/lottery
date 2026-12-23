import 'package:flutter/material.dart';
import 'package:flutter_animate_plus/flutter_animate.dart';
import 'package:lottery/screens/lotto_page.dart';
import 'package:lottery/widgets/my_container.dart';
import 'package:lottery/widgets/my_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final String _assetsPath = "assets/";
  final String _assetsImagesPath = "images/";

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        body: SafeArea(
          child: Center(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque, // 위젯이 없는 공간도 터치로 인정
              onTap: () {
                FocusScope.of(context).unfocus(); // 현재 포커스를 없앤다.
              },
              // 스크롤뷰를 넣어서 오버플로우 문제를 해결
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 80),
                    Image.asset(
                          "$_assetsPath${_assetsImagesPath}codingchef.png",
                          width: 150,
                          height: 150,
                        )
                        .animate() // 정방향으로 애니메이션 한번 실행
                        .fade() // 통합 페이드 기능, 아무 설정이 없으므로 fadeIn()이 실행
                        .slideY(begin: -3, end: 0) // 위에서 아래로 슬라이드
                        .animate(
                          onPlay: (controller) =>
                              controller.repeat(), // 정방향으로 애니메이션 반복 실행
                        )
                        .shake(
                          // Z축 기준으로 흔들기
                          hz: 4, // 초당 4번
                          curve: Curves.easeInOutCubic, // 커브 설정
                          duration: 1800.ms, // 1.8초 동안 실행
                        ),
                    const SizedBox(height: 5),
                    Text(
                          "반갑습니다!",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                        .animate() // 정방향으로 애니메이션 한번 실행
                        .fade(delay: 500.ms) // 0.5초 딜레이 후 fadeIn() 실행
                        .slideX(begin: -2, end: 0) // 왼쪽에서 오른쪽으로 슬라이드
                        .tint(
                          color: Colors.purple,
                          delay: 1000.ms,
                        ), // 글자 색을 1초에 걸쳐 보라색으로 변경
                    const SizedBox(height: 5),
                    Text(
                          "진행하시려면 로그인하세요",
                          style: TextStyle(color: Colors.grey[700]),
                        )
                        .animate() // 정방향으로 애니메이션 한번 실행
                        .fade(delay: 500.ms) // 0.5초 딜레이 후 fadeIn() 실행
                        .slideX(begin: 2, end: 0), // 오른쪽에서 왼쪽으로 슬라이드
                    const SizedBox(height: 25),
                    MyTextField(
                      controller: _emailController,
                      hintText: "유저 이름",
                      obscureText: false,
                      inputType: TextInputType.emailAddress, // 이메일 타입으로 강제
                    ).animate().fade().slideX(
                      begin: -3,
                      end: 0,
                      duration: 900.ms,
                    ),
                    const SizedBox(height: 25),
                    MyTextField(
                      controller: _passwordController,
                      hintText: "비밀번호",
                      obscureText: true,
                      // 비밀번호 타입은 없다.
                    ).animate().fade().slideX(
                      begin: 3,
                      end: 0,
                      duration: 900.ms,
                    ),
                    const SizedBox(height: 25),
                    GestureDetector(
                      onTap: () {
                        // 로그인 되었으면,
                        if (_emailController.text == 'email@email.com' &&
                            _passwordController.text == "123456") {
                          // 로또 페이지 이동
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LottoPage(),
                            ),
                          );
                          // 이메일이 다르면
                        } else if (_emailController.text != 'email@email.com' &&
                            _passwordController.text == "123456") {
                          // 스낵바 출력
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Center(child: Text("이메일을 확인하세요")),
                              duration: const Duration(seconds: 5),
                            ),
                          );
                        } else if (_passwordController.text != "123456" &&
                            _passwordController.text != "123456") {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Center(child: Text("비밀번호를 확인하세요")),
                              duration: const Duration(seconds: 5),
                            ),
                          );
                        }
                      },
                      child: MyContainer(
                        width: 120,
                        height: 50,
                        backgroundColor: Colors.orange[300],
                        radius: 20,
                        icon: const Icon(Icons.arrow_forward),
                      ).animate().fade(delay: 1000.ms),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "회원이 아니신가요?",
                          style: TextStyle(color: Colors.grey[700]),
                        ).animate().fade().slideX(
                          begin: -3,
                          end: 0,
                          duration: 300.ms,
                        ),
                        TextButton(
                          onPressed: () {
                            // 회원가입 기능
                          },
                          child:
                              const Text(
                                "가입",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ).animate().fade().slideX(
                                begin: 3,
                                end: 0,
                                duration: 300.ms,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const SizedBox(height: 30),
                            const Text(
                              "Powerd by CodingChef",
                              style: TextStyle(fontSize: 11),
                            ).animate().fade().slideX(
                              begin: -3,
                              end: 0,
                              delay: 300.ms,
                            ),
                          ],
                        ),
                        const SizedBox(width: 10),
                        MyContainer(
                              width: 50,
                              height: 50,
                              backgroundColor: Colors.grey[200],
                              radius: 16,
                              imagePath:
                                  "$_assetsPath${_assetsImagesPath}codingchef3.png",
                            )
                            .animate()
                            .slideX(begin: 3, end: 0, duration: 300.ms)
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            // 표면에 금속성 반짝임 애니메이션
                            .shimmer(delay: 1000.ms, duration: 1800.ms),
                        const SizedBox(width: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
