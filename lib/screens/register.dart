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
    final size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        // appBar: AppBar(
        //   leading: Padding(
        //     padding: const EdgeInsets.only(
        //       top: 8,
        //       left: 8,
        //     ),
        //     child: Image.asset(
        //       'assets/logo without background.png',
        //       width: 200,
        //       fit: BoxFit.contain,
        //     ),
        //   ),
        //   centerTitle: true,
        //   actions: [
        //     !isLogin
        //         ? CustomButton(
        //             text: 'Login',
        //             icon: null,
        //             onPress: () {
        //               Get.to(
        //                 () => Register(isLogin: true),
        //                 preventDuplicates: false,
        //               );
        //             },
        //             size: const Size(60, 45),
        //             color: Colors.yellow.shade800,
        //             textSize: 10,
        //             textColor: Colors.black,
        //             needShadow: false,
        //           )
        //         : CustomButton(
        //             text: 'Register',
        //             icon: null,
        //             onPress: () {
        //               Get.to(
        //                 () => Register(isLogin: false),
        //                 preventDuplicates: false,
        //               );
        //             },
        //             size: const Size(60, 45),
        //             color: Colors.yellow.shade800,
        //             textSize: 10,
        //             textColor: Colors.black,
        //             needShadow: false,
        //           ),
        //   ],
        //   iconTheme: const IconThemeData(
        //     color: Color(0xffD1251B),
        //   ),
        // ),
          body: Stack(
            children: [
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
              !isLogin
                  ? Column(
                children: [
                  SizedBox(height: 50,),
                  Container(
                    padding: EdgeInsets.only(left: 16.0, right: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Image.asset(
                        //   'assets/logo without background.png',
                        //   width: 80,
                        //   height: 80,
                        //   fit: BoxFit.contain,
                        // ),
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
                          size: const Size(70, 45),
                          color: Colors.yellow.shade800,
                          textSize: 14,
                          textColor: Colors.white,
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
                          size: const Size(80, 45),
                          color: Colors.yellow.shade800,
                          textSize: 14,
                          textColor: Colors.white,
                          needShadow: false,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 50,),
                  Center(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/logo without background.png",
                            height: 120,
                          ),
                          SizedBox(height: 16.0,),
                          Text(
                            isLogin
                                ? 'Welcome! Login & Start Playing.'
                                : 'Register Now, it\'s Free.',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          SizedBox(height: 16.0,),

                          // SizedBox(
                          //   height: 70,
                          //   width: 360,
                          //   child: CustomTextField(
                          //     phone: _phone,
                          //     hint: 'Mobile No.',
                          //     maxLength: 10,
                          //     type: TextInputType.number,
                          //     icon: const Icon(
                          //       Icons.mobile_friendly,
                          //       color: Color.fromARGB(255, 128, 21, 14),
                          //     ),
                          //     padding: true,
                          //   ),
                          // ),
                          Container(
                            padding: EdgeInsets.only(left: 20.0,right: 20.0),
                            child: Column(
                              children: [
                                _buildInputField(
                                  controller: _phone,
                                  hint: 'Mobile No.',
                                  icon: Icons.phone,
                                  inputType: TextInputType.number,
                                ),
                                SizedBox(height: 20,),
                                _buildInputField(
                                  controller: _referId,
                                  hint: 'Referral (Optional)',
                                  icon: Icons.shortcut,
                                  inputType: TextInputType.text,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20,),

                          // CustomButton(
                          //   text: isLogin
                          //       ? 'Login with OTP'
                          //       : 'Register for Free',
                          //   onPress: () async {
                          //     if (!isLogin) {
                          //       if (
                          //           // _email.text.isEmail &&
                          //           // _username.text.isNotEmpty &&
                          //           _phone.text.length == 10
                          //           // &&  _password.text.isNotEmpty &&
                          //           // _cpassword.text.isNotEmpty &&
                          //           // _password.text == _cpassword.text
                          //           ) {
                          //         context.loaderOverlay.show();
                          //         await Auth().register(
                          //           username: _username.text,
                          //           phone: _phone.text,
                          //           email: _email.text,
                          //           password: _password.text,
                          //           cpassword: _cpassword.text,
                          //           referral: _referId.text,
                          //         );
                          //         context.loaderOverlay.hide();
                          //       } else {
                          //         Toast.myToast(
                          //           content:
                          //               'Please fill all the details correctly',
                          //         );
                          //       }
                          //     }
                          //   },
                          //   size: const Size(350, 45),
                          //   needShadow: false,
                          // ),
                          _buildActionButton(
                            text: isLogin
                                ? 'Login with OTP'
                                : 'Register for Free',
                            onPressed: () async{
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
                              // if (_phone.text.length == 10) {
                              //   // Perform Login or Registration
                              // } else {
                              //   // Show Error
                              //   print('Invalid input');
                              // }
                            },
                          ),
                          const SizedBox(height: 20),
// Terms and Conditions
                          if (!isLogin)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(
                                    'assets/Asset 35.png',
                                    width: 22,
                                    height: 22,
                                    color: Colors.orange,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'By registering you accept you are 18+ and accept our',
                                        style: TextStyle(color: Colors.white70),
                                      ),
                                      //GestureDetector(
                                      //   onTap: () {
                                      //     // Navigate to T&C
                                      //   },
                                      //   child: const Text(
                                      //     'Terms & Conditions',
                                      //     style: TextStyle(
                                      //       color: Colors.yellow,
                                      //       decoration: TextDecoration.underline,
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),

                              ],
                            ),

                          const SizedBox(height: 20),

                          // !isLogin
                          //     ? Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Padding(
                          //             padding: const EdgeInsets.all(8.0),
                          //             child: Image.asset(
                          //               'assets/Asset 35.png',
                          //               width: 25,
                          //               height: 25,
                          //               color:  Colors.orange,
                          //             ),
                          //           ),
                          //           const Text(
                          //             'By registering you accept you are 18+ and accept our ',
                          //             style: TextStyle(fontSize: 14),
                          //           ),
                          //           Text(
                          //             'T&C',
                          //             style: underlineTextStyle.copyWith(
                          //                 fontSize: 14),
                          //           ),
                          //         ],
                          //       )
                          //     : Container(),
                          GestureDetector(
                            onTap: () {
                              // Navigate to T&C
                            },
                            child: const Text(
                              'Terms & Conditions',
                              style: TextStyle(
                                color: Colors.yellow,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => Register(isLogin: !isLogin),
                                preventDuplicates: false,
                              );
                            },
                            child: RichText(
                              text: TextSpan(
                                text: isLogin
                                    ? 'Not a Member yet? '
                                    : 'Already a Member? ',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                children: [
                                  TextSpan(
                                    text: isLogin
                                        ? 'Register Now'
                                        : 'Login Now',
                                    style: const TextStyle(
                                      color: Colors.yellow,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.all(15.0),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Text(
                          //         isLogin
                          //             ? 'Not a Member yet? '
                          //             : 'Already a member? ',
                          //         style: const TextStyle(
                          //           fontSize: 15,
                          //         ),
                          //       ),
                          //       InkWell(
                          //         onTap: () {
                          //           Get.off(
                          //             () => Register(isLogin: true),
                          //             preventDuplicates: false,
                          //           );
                          //         },
                          //         child: Text(
                          //           isLogin ? 'Register Now' : 'Login Now',
                          //           style: const TextStyle(
                          //             fontSize: 15,
                          //             color: Color.fromARGB(255, 128, 21, 14),
                          //             fontWeight: FontWeight.w500,
                          //             decoration: TextDecoration.underline,
                          //           ),
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
                  : Obx(
                    () => Column(
                  children: [
                    SizedBox(height: 50,),
                    Container(
                      padding: EdgeInsets.only(left: 16.0, right: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Image.asset(
                          //   'assets/logo without background.png',
                          //   width: 80,
                          //   height: 80,
                          //   fit: BoxFit.contain,
                          // ),
                          CustomButton(
                            text: 'Register',
                            icon: null,
                            onPress: () {
                              Get.to(
                                    () => Register(isLogin: false),
                                preventDuplicates: false,
                              );
                            },
                            size: const Size(80, 45),
                            color: Colors.yellow.shade800,
                            textSize: 14,
                            textColor: Colors.white,
                            needShadow: false,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 50,),

                    Center(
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
                                style: textStyle1.copyWith(fontSize: 15,color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 20),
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
                              Container(
                                padding: EdgeInsets.only(left: 20.0,right: 20.0),
                                child: Column(
                                  children: [
                                    _buildInputField(
                                      controller: _phone,
                                      hint: 'Mobile No.',
                                      icon: Icons.phone,
                                      inputType: TextInputType.number,
                                    ),
                                  ],
                                ),
                              ),
                            SizedBox(height: 30,),

                            // SizedBox(
                            //   height: 70,
                            //   width: 360,
                            //   child: CustomTextField(
                            //     phone: _phone,
                            //     hint: 'Phone Number',
                            //     maxLength: 10,
                            //     type: TextInputType.number,
                            //     icon: const Icon(
                            //       Icons.mobile_friendly,
                            //       color: Color.fromARGB(255, 128, 21, 14),
                            //     ),
                            //     padding: true,
                            //   ),
                            // ),
                            if (otpLogin.value)
                              _buildActionButton(
                                text:  'Login with OTP',
                                onPressed: () async{
                                  if (_phone.text.length == 10) {
                                    context.loaderOverlay.show();
                                    await Auth().loginPhone(phone: _phone.text);
                                    context.loaderOverlay.hide();
                                  } else {
                                    Toast.myToast(
                                        content: 'Enter valid mobile number');
                                  }
                                },
                              ),
                            SizedBox(height: 30,),

                            GestureDetector(
                              onTap: () {
                                Get.to(
                                      () => Register(isLogin: !isLogin),
                                  preventDuplicates: false,
                                );
                              },
                              child: RichText(
                                text: TextSpan(
                                  text: isLogin
                                      ? 'Not a Member yet? '
                                      : 'Already a Member? ',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: isLogin
                                          ? 'Register Now'
                                          : 'Login Now',
                                      style: const TextStyle(
                                        color: Colors.yellow,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // CustomButton(
                            //   text: 'Login with OTP',
                            //   onPress: () async {
                            //     if (_phone.text.length == 10) {
                            //       context.loaderOverlay.show();
                            //       await Auth().loginPhone(phone: _phone.text);
                            //       context.loaderOverlay.hide();
                            //     } else {
                            //       Toast.myToast(
                            //           content: 'Enter valid mobile number');
                            //     }
                            //   },
                            //   size: const Size(350, 45),
                            //   needShadow: false,
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}

Widget _buildInputField({
  required TextEditingController controller,
  required String hint,
  required IconData icon,
  TextInputType inputType = TextInputType.text,
}) {
  return Container(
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
      maxLength: hint == 'Mobile No.' ? 10 : null,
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



// class Register extends StatelessWidget {
//   final bool isLogin;
//   final TextEditingController _phone = TextEditingController(),
//       _username = TextEditingController(),
//       _referId = TextEditingController(),
//       _email = TextEditingController(),
//       _password = TextEditingController(),
//       _cpassword = TextEditingController();
//
//   Register({Key? key, required this.isLogin}) : super(key: key);
//   RxBool otpLogin = true.obs;
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return WillPopScope(
//       onWillPop: onWillPop,
//       child: Scaffold(
//         body: Stack(
//           children: [
//             // Background Gradient
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.white,
//                     const Color(0xff660403).withOpacity(0.8),
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//             ),
//             // Background Logo with Blur
//             Center(
//               child: Opacity(
//                 opacity: 0.05,
//                 child: Image.asset(
//                   'assets/logo without background.png',
//                   height: size.width * 0.8,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//             // Foreground Content
//             Column(
//               children: [
//                 // Spacing for AppBar Margin
//                  SizedBox(height: 40),
//                 Container(
//                   padding: EdgeInsets.only(left: 16.0,right: 10),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset(
//                         'assets/logo without background.png',
//                         width: 80,
//                         height: 80,
//                         fit: BoxFit.contain,
//                       ),
//                       !isLogin
//                           ? CustomButton(
//                         text: 'Login',
//                         icon: null,
//                         onPress: () {
//                           Get.to(
//                                 () => Register(isLogin: true),
//                             preventDuplicates: false,
//                           );
//                         },
//                         size: const Size(70, 45),
//                         color: Colors.yellow.shade800,
//                         textSize: 14,
//                         textColor: Colors.white,
//                         needShadow: false,
//                       )
//                           : CustomButton(
//                         text: 'Register',
//                         icon: null,
//                         onPress: () {
//                           Get.to(
//                                 () => Register(isLogin: false),
//                             preventDuplicates: false,
//                           );
//                         },
//                         size: const Size(80, 45),
//                         color: Colors.yellow.shade800,
//                         textSize: 14,
//                         textColor: Colors.white,
//                         needShadow: false,
//                       ),
//                     ],
//                   ),
//                 ),
//                 // AppBar(
//                 //   backgroundColor: Colors.white,
//                 //   elevation: 0,
//                 //   toolbarHeight: 60,
//                 //   leading: Padding(
//                 //     padding: const EdgeInsets.only(top: 8, left: 8),
//                 //     child: Image.asset(
//                 //       'assets/logo without background.png',
//                 //       width: 200,
//                 //       fit: BoxFit.contain,
//                 //     ),
//                 //   ),
//                 //   centerTitle: true,
//                 //   actions: [
//                 //     !isLogin
//                 //         ? CustomButton(
//                 //       text: 'Login',
//                 //       icon: null,
//                 //       onPress: () {
//                 //         Get.to(
//                 //               () => Register(isLogin: true),
//                 //           preventDuplicates: false,
//                 //         );
//                 //       },
//                 //       size: const Size(60, 45),
//                 //       color: Colors.yellow.shade800,
//                 //       textSize: 10,
//                 //       textColor: Colors.black,
//                 //       needShadow: false,
//                 //     )
//                 //         : CustomButton(
//                 //       text: 'Register',
//                 //       icon: null,
//                 //       onPress: () {
//                 //         Get.to(
//                 //               () => Register(isLogin: false),
//                 //           preventDuplicates: false,
//                 //         );
//                 //       },
//                 //       size: const Size(60, 45),
//                 //       color: Colors.yellow.shade800,
//                 //       textSize: 10,
//                 //       textColor: Colors.black,
//                 //       needShadow: false,
//                 //     ),
//                 //   ],
//                 // ),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const SizedBox(height: 60),
//                         // App Bar Logo
//                         Image.asset(
//                           "assets/logo without background.png",
//                           height: 120,
//                         ),
//                         const SizedBox(height: 20),
//                         // Title Text
//                         Text(
//                           isLogin
//                               ? 'Welcome! Login & Start Playing.'
//                               : 'Register Now, it\'s Free.',
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         // Input Fields
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Column(
//                             children: [
//                               // Phone Number Field
//                               _buildInputField(
//                                 controller: _phone,
//                                 hint: 'Mobile No.',
//                                 icon: Icons.phone,
//                                 inputType: TextInputType.number,
//                               ),
//                               const SizedBox(height: 15),
//                               // Referral Field
//                               if (!isLogin)
//                                 _buildInputField(
//                                   controller: _referId,
//                                   hint: 'Referral (Optional)',
//                                   icon: Icons.shortcut,
//                                   inputType: TextInputType.text,
//                                 ),
//                               const SizedBox(height: 25),
//                               // Action Button
//                               _buildActionButton(
//                                 text: isLogin
//                                     ? 'Login with OTP'
//                                     : 'Register for Free',
//                                 onPressed: () async{
//                                   if (!isLogin) {
//                                     if (
//                                     // _email.text.isEmail &&
//                                     // _username.text.isNotEmpty &&
//                                     _phone.text.length == 10
//                                     // &&  _password.text.isNotEmpty &&
//                                     // _cpassword.text.isNotEmpty &&
//                                     // _password.text == _cpassword.text
//                                     ) {
//                                       context.loaderOverlay.show();
//                                       await Auth().register(
//                                         username: _username.text,
//                                         phone: _phone.text,
//                                         email: _email.text,
//                                         password: _password.text,
//                                         cpassword: _cpassword.text,
//                                         referral: _referId.text,
//                                       );
//                                       context.loaderOverlay.hide();
//                                     } else {
//                                       Toast.myToast(
//                                         content:
//                                         'Please fill all the details correctly',
//                                       );
//                                     }
//                                   }
//                                   // if (_phone.text.length == 10) {
//                                   //   // Perform Login or Registration
//                                   // } else {
//                                   //   // Show Error
//                                   //   print('Invalid input');
//                                   // }
//                                 },
//                               ),
//                               const SizedBox(height: 20),
//                               // Terms and Conditions
//                               if (!isLogin)
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     const Text(
//                                       'By registering, you accept our ',
//                                       style:
//                                       TextStyle(color: Colors.white70),
//                                     ),
//                                     GestureDetector(
//                                       onTap: () {
//                                         // Navigate to T&C
//                                       },
//                                       child: const Text(
//                                         'Terms & Conditions',
//                                         style: TextStyle(
//                                           color: Colors.yellow,
//                                           decoration: TextDecoration.underline,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               const SizedBox(height: 20),
//                               // Switch between Login and Register
//                               GestureDetector(
//                                 onTap: () {
//                                   Get.to(
//                                         () => Register(isLogin: !isLogin),
//                                     preventDuplicates: false,
//                                   );
//                                 },
//                                 child: RichText(
//                                   text: TextSpan(
//                                     text: isLogin
//                                         ? 'Not a Member yet? '
//                                         : 'Already a Member? ',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                     ),
//                                     children: [
//                                       TextSpan(
//                                         text: isLogin
//                                             ? 'Register Now'
//                                             : 'Login Now',
//                                         style: const TextStyle(
//                                           color: Colors.yellow,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInputField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     TextInputType inputType = TextInputType.text,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 8,
//             offset: const Offset(2, 4),
//           ),
//         ],
//       ),
//       child: TextField(
//         controller: controller,
//         keyboardType: inputType,
//         maxLength: hint == 'Mobile No.' ? 10 : null,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: Colors.orange),
//           hintText: hint,
//           counterText: "", // Hides the counter
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide.none,
//           ),
//           filled: true,
//           fillColor: Colors.white,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 15),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildActionButton({
//     required String text,
//     required VoidCallback onPressed,
//   }) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.orange,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
//         elevation: 8,
//       ),
//       child: Text(
//         text,
//         style: const TextStyle(
//           fontSize: 16,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
//
//   Future<bool> onWillPop() async => true;
// }
