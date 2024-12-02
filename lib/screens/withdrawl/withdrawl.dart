import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/screens/withdrawl/withdrawl_details.dart';
import 'package:rummy/screens/withdrawl/withdrawl_request.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  LineIcons.moneyBill,
                  color: Colors.red.shade900,
                ),
                const SizedBox(width: 10),
                Text(
                  'Withdrawals',
                  style: TextStyle(
                    color: Colors.red.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Colors.red.shade900),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 5,
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                Get.to(() => RequestWithdrawal());
              },
              title: const Text('Request Withdrawal'),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 20,
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 5,
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                Get.to(() => const WithdrawalDetails());
              },
              title: const Text('Withdrawal Details'),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: CustomBottomNavigation(
      //   index: 2,
      //   myKey: _scaffoldKey,
      // ),
    );
  }
}
