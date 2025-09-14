import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/screens/withdrawl/withdrawl_details.dart';
import 'package:rummy/screens/withdrawl/withdrawl_request.dart';
import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';
import 'package:rummy/screens/withdrawl/withdrawl_request.dart' hide AddCash;

class Withdrawl extends StatelessWidget {
  Withdrawl({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo without background.png'),
        ),
        centerTitle: true,
        actions: [
          CustomButton(
            text: 'Add Cash',
            icon: 'assets/Asset 14.svg',
            onPress: () {
              Get.to(() => const AddCash());
            },
            size: const Size(110, 45),
            needShadow: false,
          ),
        ],
        title: const Column(
          children: [
            Text(
              'Chips',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 10,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '9750',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Icon(
                  Icons.refresh_outlined,
                  color: Colors.green,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 125, 16, 8),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFFFEBEE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Icon(LineIcons.moneyBill, color: Colors.red.shade900, size: 28),
                  const SizedBox(width: 10),
                  Text(
                    'Withdrawals',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Divider(color: Colors.red.shade200, thickness: 1.5, indent: 20, endIndent: 20),
            const SizedBox(height: 10),
            _buildOptionTile(
              title: 'Request Withdrawal',
              icon: Icons.arrow_forward_ios,
              onTap: () => Get.to(() => RequestWithdrawal()),
            ),
            const SizedBox(height: 10),
            _buildOptionTile(
              title: 'Withdrawal Details',
              icon: Icons.arrow_forward_ios,
              onTap: () => Get.to(() => const WithdrawalDetails()),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              spreadRadius: 2,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: Text(
          'Secure and Fast Withdrawals',
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Card(
        elevation: 3,
        shadowColor: Colors.red.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          trailing: Icon(icon, color: Colors.grey.shade700, size: 20),
          tileColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        ),
      ),
    );
  }
}

// class Withdrawl extends StatelessWidget {
//   Withdrawl({super.key});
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
//         centerTitle: true,
//         actions: [
//           CustomButton(
//             text: 'Add Cash',
//             icon: 'assets/Asset 14.svg',
//             onPress: () {
//               Get.to(() => const AddCash());
//             },
//             size: const Size(110, 45),
//             needShadow: false,
//           ),
//         ],
//         title: const Column(
//           children: [
//             Text(
//               'Chips',
//               style: TextStyle(
//                 color: Colors.white54,
//                 fontSize: 10,
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   '9750',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15,
//                   ),
//                 ),
//                 Icon(
//                   Icons.refresh_outlined,
//                   color: Colors.green,
//                   size: 20,
//                 ),
//               ],
//             ),
//           ],
//         ),
//         iconTheme: const IconThemeData(
//           color: Color.fromARGB(255, 125, 16, 8),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Icon(
//                   LineIcons.moneyBill,
//                   color: Colors.red.shade900,
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   'Withdrawals',
//                   style: TextStyle(
//                     color: Colors.red.shade900,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Divider(color: Colors.red.shade900),
//           Container(
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey,
//                   blurRadius: 5,
//                 ),
//               ],
//             ),
//             child: ListTile(
//               onTap: () {
//                 Get.to(() => RequestWithdrawal());
//               },
//               title: const Text('Request Withdrawal'),
//               trailing: const Icon(
//                 Icons.arrow_forward_ios,
//                 size: 20,
//               ),
//             ),
//           ),
//           Container(
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey,
//                   blurRadius: 5,
//                 ),
//               ],
//             ),
//             child: ListTile(
//               onTap: () {
//
//                 Get.to(() => const WithdrawalDetails());
//               },
//               title: const Text('Withdrawal Details'),
//               trailing: const Icon(
//                 Icons.arrow_forward_ios,
//                 size: 20,
//               ),
//             ),
//           ),
//         ],
//       ),
//       // bottomNavigationBar: CustomBottomNavigation(
//       //   index: 2,
//       //   myKey: _scaffoldKey,
//       // ),
//     );
//   }
// }
