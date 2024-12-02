// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

import '../../addcash.dart';

class LoyaltyTournament extends StatelessWidget {
  LoyaltyTournament({super.key});

  var textStyle = const TextStyle(
    color: Color.fromARGB(255, 99, 7, 7),
    fontWeight: FontWeight.bold,
  );

  var textStyle2 = const TextStyle(fontSize: 8);

  var textStyle3 = const TextStyle(
    fontSize: 12,
    color: Colors.black,
  );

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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Loyalty Point Based Tournaments',
                  style: textStyle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Some text ' * 10,
                  style: textStyle3,
                ),
              ),
              const SizedBox(height: 400),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Some text ' * 10,
                  style: textStyle3,
                ),
              ),
              CustomButton(
                text: 'Play Now',
                onPress: () {},
                size: const Size(100, 30),
                needShadow: false,
                textSize: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
