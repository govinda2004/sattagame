import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/screens/loading.dart';
import 'package:rummy/screens/register.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => Register(isLogin: true));
    });
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 125, 16, 8),
      body: Center(
        child: Image.asset(
          'assets/logo without background.png',
          height: 150,
        ),
      ),
    );
  }
}
