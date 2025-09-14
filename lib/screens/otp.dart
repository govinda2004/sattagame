// ignore_for_file: use_build_context_synchronously, must_be_immutable

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:rummy/repository/authentication.dart';

import '../custom/custom_elevated_button.dart';
import '../custom/custom_textfield.dart';
import '../custom/toast.dart';
import '../styles/styles.dart';
class OTPVerification extends StatelessWidget {
  final String phone;
  final bool isSignup;
  OTPVerification({
    super.key,
    required this.phone,
    required this.isSignup,
  });

  var seconds = 30.obs;
  final _otp = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Timer to update countdown
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value -= 1;
      }
    });

    final size = MediaQuery.of(context).size;

    return Obx(
          () => Scaffold(
        body: Stack(
          children: [
            // Gradient Background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    const Color(0xff660403).withOpacity(0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            // Centered Logo as Background Watermark
            Center(
              child: Opacity(
                opacity: 0.05,
                child: Image.asset(
                  'assets/logo without background.png',
                  height: size.width * 0.8,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // OTP Form
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/logo without background.png",
                      height: 120,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'OTP Verification',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildInputField(
                      controller: _otp,
                      hint: 'Enter OTP',
                      icon: Icons.code,
                      inputType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Resend OTP in ${seconds.value}s",
                          style: const TextStyle(color: Colors.white70),
                        ),
                        if (seconds.value == 0)
                          TextButton(
                            onPressed: () {
                              seconds.value = 30;
                              Auth().loginPhone(phone: phone, canPush: false);
                            },
                            child: const Text(
                              "Resend",
                              style: TextStyle(
                                color: Colors.yellow,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildActionButton(
                      text: 'Verify OTP',
                      onPressed: () async {
                        if (_otp.text.isNotEmpty) {
                          context.loaderOverlay.show();
                          if (!isSignup) {
                            await Auth().verifyLoginOtp(
                              phone: phone,
                              otp: _otp.text,
                            );
                          } else {
                            await Auth().verifySignupOtp(
                              phone: phone,
                              otp: _otp.text,
                            );
                          }
                          context.loaderOverlay.hide();
                        } else {
                          Toast.myToast(
                            content: 'Please enter the OTP',
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
  }) {
    return Container(
      width: 360,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        maxLength: 6,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.orange),
          hintText: hint,
          counterText: "", // Hides the counter
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        elevation: 8,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

