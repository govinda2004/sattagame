import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';

class TrackBonus extends StatefulWidget {
  const TrackBonus({super.key});

  @override
  State<TrackBonus> createState() => _TrackBonusState();
}

class _TrackBonusState extends State<TrackBonus> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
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
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.attach_money,
                      color: Colors.red.shade900,
                    ),
                    Text(
                      'Track Bonus',
                      style: TextStyle(
                        color: Colors.red.shade900,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: Colors.red.shade900),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 140,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    children: [
                      Container(
                        color: Colors.grey[400],
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: DefaultTextStyle(
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text('NAME'),
                                Spacer(),
                                Text('BONUS'),
                                SizedBox(width: 20),
                                Text('STATUS'),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'No friends invited yet.',
                            style: TextStyle(color: Colors.black),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Invite Now',
                              style: TextStyle(
                                color: Colors.indigo,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: CustomBottomNavigation(
          index: 2,
          myKey: _scaffoldKey,
        ),
      ),
    );
  }
}
