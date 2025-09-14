// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_dialog.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/custom/custom_textfield.dart';

import '../../custom/custom_container.dart';
import '../../custom/toast.dart';
import '../../repository/authentication.dart';

class ProfileDetails extends StatelessWidget {
  ProfileDetails({super.key});

  final TextEditingController _username = TextEditingController.fromValue(
    TextEditingValue(
      text: playerData['player']['firstName'] + " " + playerData['player']['lastName'],
    ),
  ),
      password = TextEditingController(),
      email = TextEditingController.fromValue(
        TextEditingValue(
          text: playerData['player']['email'] ?? "",
        ),
      ),
      phone = TextEditingController.fromValue(TextEditingValue(
        text: playerData['player']['phone'],
      ));

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          username(),
          const Divider(color: Colors.black26),
          emailRow(email: email, password: password),
          const Divider(color: Colors.black26),
          phoneRow(phone: phone),
          // const Divider(color: Colors.black26),
          // const SizedBox(height: 5),
        ],
      ),
    );
  }

  Padding username() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.person, color: Colors.orange,),
          SizedBox(width: 10,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "User Name",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 2,),
              Text(
                "${_username.text}",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const Spacer(),
          // IconButton(
          //   onPressed: () {},
          //   icon: const Icon(
          //     Icons.info_outline_rounded,
          //     color: Color(0xffD1251B),
          //   ),
          // ),
          InkWell(
            onTap: () {
              CustomDialog.showDialog(
                [
                  CustomTextField(
                    phone: _username,
                    hint: 'Username',
                    type: TextInputType.name,
                    icon: const Icon(Icons.person),
                    padding: true,
                  ),
                  CustomButton(
                    text: 'Change',
                    onPress: () {
                      Auth().updateDetails(
                        body: {
                          "userName": _username.text,
                        },
                      );
                      Get.back();
                      Toast.myToast(content: 'Username Changed successfully');
                    },
                    size: const Size(100, 30),
                    needShadow: false,
                  ),
                ],
                'Details',
              );
            },
            child: Padding(
                padding: EdgeInsets.all(8.0),
                child: const Icon(Icons.edit_rounded,color: Color.fromARGB(255, 125, 16, 8),))
          ),
        ],
      ),
    );
  }
}

class phoneRow extends StatelessWidget {
  final TextEditingController phone;
  const phoneRow({
    Key? key,
    required this.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.phone, color: Colors.orange,),
          SizedBox(width: 10,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Mobile  No.",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 2,),
              Text(
                "${phone.text}",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          // Text(
          //   'Mobile\n${phone.text}',
          //   style: const TextStyle(
          //     fontSize: 12,
          //     color: Colors.black,
          //   ),
          // ),
          const Spacer(),
          InkWell(
            onTap: () {
              Toast.myToast(
                  content: "You can't change mobile number");
              // CustomDialog.showDialog(
              //   [
              //     CustomTextField(
              //       phone: phone,
              //       hint: 'Mobile Number',
              //       type: TextInputType.phone,
              //       icon: const Icon(Icons.mobile_friendly),
              //       padding: true,
              //     ),
              //     CustomButton(
              //       text: 'Change',
              //       onPress: () {
              //         Get.back();
              //         Toast.myToast(
              //             content: 'Phone number changed successfully');
              //       },
              //       size: const Size(100, 30),
              //       needShadow: false,
              //     ),
              //   ],
              //   'Details',
              // );
            },
              child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: const Icon(Icons.edit_rounded,color: Colors.grey,))
          ),
        ],
      ),
    );
  }
}

class emailRow extends StatelessWidget {
  const emailRow({
    Key? key,
    required this.email,
    required this.password,
  }) : super(key: key);

  final TextEditingController email;
  final TextEditingController password;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.person, color: Colors.orange,),
          SizedBox(width: 10,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Email ID",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 2,),
              Text(
                "${email.text.isNotEmpty ? email.text : '-----------------'}",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          // Text(
          //   'Email\n${email.text}',
          //   style: const TextStyle(
          //     fontSize: 12,
          //     color: Colors.black,
          //   ),
          // ),
          const Spacer(),
          InkWell(
            onTap: () {
              CustomDialog.showDialog(
                [
                  CustomTextField(
                    phone: email,
                    hint: 'Email',
                    type: TextInputType.emailAddress,
                    icon: const Icon(Icons.email),
                    padding: true,
                  ),
                  CustomButton(
                    text: 'Change',
                    onPress: () {
                      Get.back();
                      Toast.myToast(content: 'Email changed successfully');
                    },
                    size: const Size(100, 30),
                    needShadow: false,
                  ),
                ],
                'Details',
              );
            },
              child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: const Icon(Icons.edit_rounded,color: Color.fromARGB(255, 125, 16, 8),))
          ),
        ],
      ),
    );
  }
}

// class passwordRow extends StatelessWidget {
//   const passwordRow({
//     Key? key,
//     required this.password,
//   }) : super(key: key);
//
//   final TextEditingController password;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 9.0),
//       child: Row(
//         // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const CustomContainer(
//             child: Padding(
//               padding: EdgeInsets.all(8.0),
//               child: Center(
//                 child: Text('********'),
//               ),
//             ),
//           ),
//           const Spacer(),
//           InkWell(
//             onTap: () {
//               CustomDialog.showDialog(
//                 [
//                   CustomTextField(
//                     phone: password,
//                     hint: 'Password',
//                     type: TextInputType.visiblePassword,
//                     icon: const Icon(Icons.password),
//                     padding: true,
//                   ),
//                   CustomButton(
//                     text: 'Change',
//                     onPress: () {
//                       Get.back();
//                       Toast.myToast(content: 'Password changed successfully');
//                     },
//                     size: const Size(100, 30),
//                     needShadow: false,
//                   ),
//                 ],
//                 'Details',
//               );
//             },
//             child: const CustomContainer(
//               child: Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Center(
//                   child: Text(
//                     'Change',
//                     style: TextStyle(
//                       fontSize: 10,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
