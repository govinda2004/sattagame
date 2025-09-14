import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/custom/custom_textfield.dart';
import 'package:rummy/custom/my_drawer.dart';
import 'package:rummy/repository/wallet.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../custom/toast.dart';
import 'package:flutter/material.dart';

DateTime? currentBackPressTime;

Future<bool> onWillPop() {
  DateTime now = DateTime.now();
  if (currentBackPressTime == null ||
      now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
    currentBackPressTime = now;
    Toast.myToast(content: 'Tap again to exit');
    return Future.value(false);
  }
  return Future.value(true);
}

class AddCash extends StatefulWidget {
  const AddCash({Key? key}) : super(key: key);

  @override
  State<AddCash> createState() => _AddCashState();
}

class _AddCashState extends State<AddCash> {
  final controller = TextEditingController();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/logo without background.png'),
          ),
          title: const Text(
            'Add Cash',
            style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
          ),
          centerTitle: true,
          // backgroundColor: Colors.white,
          // foregroundColor: Colors.black,
          elevation: 0,
        ),
        // endDrawer: const MyDrawer(),
      body: Container(
        // padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                // decoration: BoxDecoration(
                //   color: Colors.white,
                //   borderRadius: BorderRadius.circular(10),
                //   boxShadow: [
                //     BoxShadow(
                //       color: Colors.grey.withOpacity(0.3),
                //       spreadRadius: 2,
                //       blurRadius: 5,
                //       offset: const Offset(0, 3),
                //     ),
                //   ],
                // ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        height: 380,
                        child: GridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 20,
                          children: const [
                            CustomCashWidget(
                              price: 5000,
                            ),
                            CustomCashWidget(
                              price: 2000,
                            ),
                            CustomCashWidget(
                              price: 500,
                            ),
                            CustomCashWidget(
                              price: 100,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 3,
                              offset: const Offset(0, 2),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: CustomTextField(
                          phone: controller,
                          hint: 'Enter Amount (Rs. 10000 max)',
                          maxLength: 5,
                          type: TextInputType.number,
                          icon: const Icon(Icons.money),
                          padding: false,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'ADD CASH',
                onPress: () {
                  Wallet.addMoney(
                    body: {},
                    playerId: "",
                    amount: 5000,
                  );
                },
                size: const Size(400, 55),
                needShadow: false,
                color: controller.text.isNotEmpty
                    ? Colors.green.shade700
                    : Colors.grey,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }
}

class CustomCashWidget extends StatelessWidget {
  final int price;
  const CustomCashWidget({
    Key? key,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade200,
            Colors.green.shade400,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Text(
            'Rs.$price',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Get Rs.$price bonus',
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
          CustomButton(
            text: 'ADD CASH',
            onPress: () {
              Wallet.addMoney(
                body: {},
                playerId: "",
                amount: price,
              ).then((value) {
                Get.back();
              });
            },
            size: const Size(130, 30),
            needShadow: true,
            textSize: 10,
          ),
        ],
      ),
    );
  }
}

// DateTime? currentBackPressTime;
//
// Future<bool> onWillPop() {
//   DateTime now = DateTime.now();
//   if (currentBackPressTime == null ||
//       now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
//     currentBackPressTime = now;
//     Toast.myToast(content: 'Tap again to exit');
//     return Future.value(false);
//   }
//   return Future.value(true);
// }
//
// class AddCash extends StatefulWidget {
//   const AddCash({Key? key}) : super(key: key);
//
//   @override
//   State<AddCash> createState() => _AddCashState();
// }
//
// class _AddCashState extends State<AddCash> {
//   final controller = TextEditingController();
//
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.asset('assets/logo without background.png'),
//         ),
//       ),
//       endDrawer: const MyDrawer(),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                 color: Colors.white,
//                 child: Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: SizedBox(
//                         height: 380,
//                         child: GridView.count(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 20,
//                           crossAxisSpacing: 20,
//                           children: const [
//                             CustomCashWidget(
//                               price: 5000,
//                             ),
//                             CustomCashWidget(
//                               price: 2000,
//                             ),
//                             CustomCashWidget(
//                               price: 500,
//                             ),
//                             CustomCashWidget(
//                               price: 100,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     CustomTextField(
//                       phone: controller,
//                       hint: 'Enter Amount (Rs. 10000 max)',
//                       maxLength: 5,
//                       type: TextInputType.number,
//                       icon: const Icon(Icons.money),
//                       padding: true,
//                     ),
//                   ],
//                 ),
//               ),
//               CustomButton(
//                 text: 'ADD CASH',
//                 onPress: () {
//                   Wallet.addMoney(
//                     body: {},
//                     playerId: "",
//                     amount: 5000,
//                   );
//                 },
//                 size: const Size(400, 45),
//                 needShadow: false,
//                 color: controller.text.isNotEmpty
//                     ? const Color.fromARGB(255, 24, 140, 31)
//                     : const Color.fromARGB(255, 97, 95, 95),
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: CustomBottomNavigation(
//         index: 2,
//         myKey: _scaffoldKey,
//       ),
//     );
//   }
// }
//
// class CustomCashWidget extends StatelessWidget {
//   final int price;
//   const CustomCashWidget({
//     Key? key,
//     required this.price,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: Colors.grey.shade500,
//         ),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const SizedBox(height: 20),
//           Text(
//             'Rs.$price',
//             style: const TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.bold,
//               fontSize: 25,
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               'Get Rs.$price bonus',
//               style: const TextStyle(
//                 color: Colors.black87,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 15,
//               ),
//             ),
//           ),
//           CustomButton(
//             text: 'ADD CASH',
//             onPress: () {
//               Wallet.addMoney(
//                 body: {},
//                 playerId: "",
//                 amount: price,
//               ).then((value) {
//                 Get.back();
//               });
//             },
//             size: const Size(130, 30),
//             needShadow: false,
//             textSize: 10,
//           ),
//         ],
//       ),
//     );
//   }
// }
