import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:rummy/screens/register.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  RxInt val = 0.obs;

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(milliseconds: 13), (t) {
      if (val.value < 100) {
        val.value += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(milliseconds: 1500), () {
      Get.offAll(() => Register(isLogin: false));
    });
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 125, 16, 8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo without background.png',
              height: 150,
            ),
            Obx(
              () => CircularPercentIndicator(
                radius: 30.0,
                lineWidth: 3.0,
                percent: 1.0,
                center: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "${val.value}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                progressColor: Colors.yellow,
                animation: true,
                fillColor: const Color.fromARGB(255, 125, 16, 8),
                animationDuration: 1500,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Loading...',
              style: TextStyle(color: Colors.yellow),
            ),
          ],
        ),
      ),
    );
  }
}
