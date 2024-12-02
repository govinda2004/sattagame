// ignore_for_file: use_build_context_synchronously, must_be_immutable

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:rummy/repository/authentication.dart';

import '../custom/custom_elevated_button.dart';
import '../custom/custom_textfield.dart';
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
  var canResend = false.obs;

  @override
  Widget build(BuildContext context) {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value -= 1;
      }
    });

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(
              top: 8,
              left: 8,
            ),
            child: Image.asset(
              'assets/logo without background.png',
              width: 200,
              fit: BoxFit.contain,
            ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'OTP Verification',
                  style: textStyle1,
                ),
                SizedBox(
                  height: 70,
                  width: 360,
                  child: CustomTextField(
                    phone: _otp,
                    hint: 'OTP',
                    type: TextInputType.number,
                    maxLength: 6,
                    icon: const Icon(
                      Icons.code,
                      color: Color.fromARGB(255, 128, 21, 14),
                    ),
                    padding: true,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Resend OTP in ${seconds.value} seconds"),
                    Visibility(
                      visible: seconds.value == 0,
                      child: TextButton(
                        onPressed: () {
                          seconds.value = 30;
                          Auth().loginPhone(phone: phone, canPush: false);
                        },
                        child: const Text(
                          "Resend",
                          style: TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                CustomButton(
                  text: 'Verify OTP',
                  onPress: () async {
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
                    }
                  },
                  size: const Size(350, 45),
                  needShadow: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
