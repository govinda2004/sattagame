// ignore_for_file: must_be_immutable, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/screens/addcash.dart';

import '../custom/custom_elevated_button.dart';
import '../custom/custom_textfield.dart';
import '../custom/toast.dart';
import '../styles/styles.dart';

class Register extends StatelessWidget {
  final bool isLogin;
  final TextEditingController _phone = TextEditingController(),
      _username = TextEditingController(),
      _referId = TextEditingController(),
      _email = TextEditingController(),
      _password = TextEditingController(),
      _cpassword = TextEditingController();
  Register({Key? key, required this.isLogin}) : super(key: key);
  RxBool otpLogin = true.obs;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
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
          actions: [
            !isLogin
                ? CustomButton(
                    text: 'Login',
                    icon: null,
                    onPress: () {
                      Get.to(
                        () => Register(isLogin: true),
                        preventDuplicates: false,
                      );
                    },
                    size: const Size(60, 45),
                    color: Colors.yellow.shade800,
                    textSize: 10,
                    textColor: Colors.black,
                    needShadow: false,
                  )
                : CustomButton(
                    text: 'Register',
                    icon: null,
                    onPress: () {
                      Get.to(
                        () => Register(isLogin: false),
                        preventDuplicates: false,
                      );
                    },
                    size: const Size(60, 45),
                    color: Colors.yellow.shade800,
                    textSize: 10,
                    textColor: Colors.black,
                    needShadow: false,
                  ),
          ],
          iconTheme: const IconThemeData(
            color: Color(0xffD1251B),
          ),
        ),
        body: !isLogin
            ? Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/logo without background.png",
                        height: 150,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          isLogin
                              ? 'Welcome! Login & Start Playing.'
                              : 'Register Now, it\'s free.',
                          style: textStyle1.copyWith(fontSize: 15),
                        ),
                      ),
                      SizedBox(
                        height: 70,
                        width: 360,
                        child: CustomTextField(
                          phone: _phone,
                          hint: 'Mobile No.',
                          maxLength: 10,
                          type: TextInputType.number,
                          icon: const Icon(
                            Icons.mobile_friendly,
                            color: Color.fromARGB(255, 128, 21, 14),
                          ),
                          padding: true,
                        ),
                      ),
                      SizedBox(
                        height: 70,
                        width: 360,
                        child: CustomTextField(
                          phone: _referId,
                          hint: 'Referral (Optional)',
                          type: TextInputType.name,
                          icon: const Icon(
                            Icons.shortcut_sharp,
                            color: Color.fromARGB(255, 128, 21, 14),
                          ),
                          padding: true,
                        ),
                      ),
                      // SizedBox(
                      //   height: 70,
                      //   width: 360,
                      //   child: CustomTextField(
                      //     phone: _email,
                      //     hint: 'Email',
                      //     type: TextInputType.emailAddress,
                      //     icon: const Icon(
                      //       Icons.email,
                      //       color: Color.fromARGB(255, 128, 21, 14),
                      //     ),
                      //     padding: true,
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: 70,
                      //   width: 360,
                      //   child: CustomTextField(
                      //     phone: _password,
                      //     hint: 'Password',
                      //     type: TextInputType.visiblePassword,
                      //     icon: const Icon(
                      //       Icons.password_outlined,
                      //       color: Color.fromARGB(255, 128, 21, 14),
                      //     ),
                      //     padding: true,
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: 70,
                      //   width: 360,
                      //   child: CustomTextField(
                      //     phone: _cpassword,
                      //     hint: 'Confirm Password',
                      //     type: TextInputType.visiblePassword,
                      //     icon: const Icon(
                      //       Icons.password_outlined,
                      //       color: Color.fromARGB(255, 128, 21, 14),
                      //     ),
                      //     padding: true,
                      //   ),
                      // ),
                      CustomButton(
                        text: isLogin ? 'Login with OTP' : 'Register for Free',
                        onPress: () async {
                          if (!isLogin) {
                            if (
                                // _email.text.isEmail &&
                                // _username.text.isNotEmpty &&
                                _phone.text.length == 10
                                // &&  _password.text.isNotEmpty &&
                                // _cpassword.text.isNotEmpty &&
                                // _password.text == _cpassword.text
                                ) {
                              context.loaderOverlay.show();
                              await Auth().register(
                                username: _username.text,
                                phone: _phone.text,
                                email: _email.text,
                                password: _password.text,
                                cpassword: _cpassword.text,
                                referral: _referId.text,
                              );
                              context.loaderOverlay.hide();
                            } else {
                              Toast.myToast(
                                content:
                                    'Please fill all the details correctly',
                              );
                            }
                          }
                        },
                        size: const Size(350, 45),
                        needShadow: false,
                      ),
                      !isLogin
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(
                                    'assets/Asset 35.png',
                                    width: 15,
                                    color:
                                        const Color.fromARGB(255, 128, 21, 14),
                                  ),
                                ),
                                const Text(
                                  'By registering you accept you are 18+ and accept our ',
                                  style: TextStyle(fontSize: 10),
                                ),
                                Text(
                                  'T&C',
                                  style:
                                      underlineTextStyle.copyWith(fontSize: 10),
                                ),
                              ],
                            )
                          : Container(),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isLogin
                                  ? 'Not a Member yet? '
                                  : 'Already a member? ',
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Get.off(
                                  () => Register(isLogin: true),
                                  preventDuplicates: false,
                                );
                              },
                              child: Text(
                                isLogin ? 'Register Now' : 'Login Now',
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Color.fromARGB(255, 128, 21, 14),
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Obx(
                () => Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 50),
                        Image.asset(
                          "assets/logo without background.png",
                          height: 150,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Welcome! Login & Start Playing.',
                            style: textStyle1.copyWith(fontSize: 15),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     InkWell(
                        //       onTap: () {
                        //         otpLogin.value = false;
                        //       },
                        //       child: Container(
                        //         decoration: BoxDecoration(
                        //           color: !otpLogin.value
                        //               ? const Color(0xff660403)
                        //               : Colors.white,
                        //           borderRadius: BorderRadius.circular(15),
                        //           border: Border.all(),
                        //         ),
                        //         child: Padding(
                        //           padding: const EdgeInsets.all(8.0),
                        //           child: Center(
                        //             child: Text(
                        //               'Email & Password',
                        //               style: TextStyle(
                        //                 color: otpLogin.value
                        //                     ? Colors.black
                        //                     : Colors.white,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     const SizedBox(width: 10),
                        //     InkWell(
                        //       onTap: () {
                        //         otpLogin.value = true;
                        //       },
                        //       child: Container(
                        //         decoration: BoxDecoration(
                        //           color: otpLogin.value
                        //               ? const Color(0xff660403)
                        //               : Colors.white,
                        //           borderRadius: BorderRadius.circular(15),
                        //           border: Border.all(),
                        //         ),
                        //         child: Padding(
                        //           padding: const EdgeInsets.all(8.0),
                        //           child: Center(
                        //             child: Text(
                        //               'Mobile OTP',
                        //               style: TextStyle(
                        //                 color: !otpLogin.value
                        //                     ? Colors.black
                        //                     : Colors.white,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        if (!otpLogin.value)
                          SizedBox(
                            height: 70,
                            width: 360,
                            child: CustomTextField(
                              phone: _email,
                              hint: 'Email',
                              type: TextInputType.emailAddress,
                              icon: const Icon(
                                Icons.email,
                                color: Color.fromARGB(255, 128, 21, 14),
                              ),
                              padding: true,
                            ),
                          ),
                        if (!otpLogin.value)
                          SizedBox(
                            height: 70,
                            width: 360,
                            child: CustomTextField(
                              phone: _password,
                              hint: 'Password',
                              type: TextInputType.visiblePassword,
                              icon: const Icon(
                                Icons.password_outlined,
                                color: Color.fromARGB(255, 128, 21, 14),
                              ),
                              padding: true,
                            ),
                          ),
                        if (!otpLogin.value)
                          CustomButton(
                            text: 'Login',
                            onPress: () async {
                              if (_email.text.isEmail &&
                                  _password.text.isNotEmpty) {
                                context.loaderOverlay.show();
                                await Auth().signInEmail(
                                  email: _email.text,
                                  password: _password.text,
                                );
                                context.loaderOverlay.hide();
                              }
                            },
                            size: const Size(350, 45),
                            needShadow: false,
                          ),
                        if (otpLogin.value)
                          SizedBox(
                            height: 70,
                            width: 360,
                            child: CustomTextField(
                              phone: _phone,
                              hint: 'Phone Number',
                              maxLength: 10,
                              type: TextInputType.number,
                              icon: const Icon(
                                Icons.mobile_friendly,
                                color: Color.fromARGB(255, 128, 21, 14),
                              ),
                              padding: true,
                            ),
                          ),
                        if (otpLogin.value)
                          CustomButton(
                            text: 'Login with OTP',
                            onPress: () async {
                              if (_phone.text.length == 10) {
                                context.loaderOverlay.show();
                                await Auth().loginPhone(phone: _phone.text);
                                context.loaderOverlay.hide();
                              } else {
                                Toast.myToast(
                                    content: 'Enter valid mobile number');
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
      ),
    );
  }
}
