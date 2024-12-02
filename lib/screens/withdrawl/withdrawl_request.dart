import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/custom/custom_textfield.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/repository/withdraw.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';

class RequestWithdrawal extends StatelessWidget {
  RequestWithdrawal({super.key});

  final _controller = TextEditingController(),
      _bank = TextEditingController(),
      _ifsc = TextEditingController(),
      _name = TextEditingController(),
      _amount = TextEditingController();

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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                    'Request Withdrawal',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.red.shade900,
            ),
            topRow(),
            subtitle(),
            textFiled(
              _amount,
              const Icon(Icons.money_sharp),
              'Amount',
              TextInputType.number,
            ),
            const SizedBox(height: 20),
            transferRow(context),
            textFiled(
              _controller,
              const Icon(LineIcons.personEnteringBooth),
              'Account Name',
              TextInputType.name,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Bank Account Details',
                style: TextStyle(fontSize: 12),
              ),
            ),
            textFiled(
              _bank,
              const Icon(Icons.numbers_sharp),
              'Account Number',
              TextInputType.number,
            ),
            textFiled(
              _ifsc,
              const Icon(LineIcons.piggyBank),
              'IFSC Code',
              TextInputType.name,
            ),
            textFiled(
              _name,
              const Icon(LineIcons.prescriptionBottle),
              'Bank Name',
              TextInputType.name,
            ),
            Center(
              child: CustomButton(
                text: 'Verify And Proceed',
                onPress: () {
                  Withdraw.withdrawById(
                    id: data['playerId'],
                    body: {
                      "amount": _amount.text,
                      "accountNo": _bank.text,
                      "accountName": _controller.text,
                      "ifscCode": _ifsc.text,
                      "bankName": _name.text,
                    },
                  );
                },
                size: const Size(200, 40),
                needShadow: true,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }

  Widget transferRow(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {},
          child: Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width / 2,
            child: Column(
              children: [
                Center(
                  child: Text(
                    'Bank Transfer',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 3,
                    color: Colors.red.shade900,
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () {},
          child: Container(
            color: Colors.grey,
            width: MediaQuery.of(context).size.width / 2,
            height: 35,
            child: Column(
              children: [
                Center(
                  child: Text(
                    'UPI Transfer',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Padding textFiled(controller, icon, hint, type) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: SizedBox(
        height: 50,
        child: CustomTextField(
          phone: controller,
          hint: hint,
          icon: icon,
          padding: false,
          type: type,
        ),
      ),
    );
  }

  Padding subtitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Your withdrawal balance: Rs. 50.47',
            style: TextStyle(
              fontSize: 10,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Know More',
              style: TextStyle(
                color: Colors.red.shade900,
                fontSize: 10,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Row topRow() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            CircleAvatar(
              backgroundColor: Colors.green,
              child: Center(
                child: Text('1'),
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Amount & Method',
              style: TextStyle(
                color: Colors.green,
                fontSize: 10,
              ),
            ),
          ],
        ),
        SizedBox(
          width: 100,
          child: Divider(
            indent: 10,
            endIndent: 10,
            color: Colors.black,
          ),
        ),
        Column(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey,
              child: Center(
                child: Text(
                  '2',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Withdrawal Status',
              style: TextStyle(
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
