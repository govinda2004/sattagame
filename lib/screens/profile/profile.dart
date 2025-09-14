
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/my_drawer.dart';
import 'package:rummy/screens/profile/personal_details.dart';
import 'package:rummy/screens/profile/preferences.dart';
import 'package:rummy/screens/profile/profile_details.dart';
import 'package:rummy/screens/profile/transaction_history.dart';

import '../../custom/custom_expandable_tile.dart';
import 'account_details.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.asset('assets/logo without background.png'),
          ),
        ],
      ),
      endDrawer: const MyDrawer(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              CustomExpandableTile(
                icons: Icons.account_box,
                expanded: false,
                text: 'Account Details',
                child: const AccountDetails(),
              ),
              const SizedBox(height: 10),
              CustomExpandableTile(
                icons: Icons.person,
                expanded: false,
                text: 'Profile Details',
                child: ProfileDetails(),
              ),
              const SizedBox(height: 10),
              CustomExpandableTile(
                icons: Icons.info_outline,
                expanded: false,
                text: 'Personal Details',
                child: const PersonalDetails(),
              ),
              const SizedBox(height: 10),
              CustomExpandableTile(
                icons: Icons.settings,
                expanded: false,
                text: 'Preferences',
                child: const Preferences(),
              ),
              const SizedBox(height: 10),
              CustomExpandableTile(
                icons: Icons.history,
                expanded: false,
                text: 'Transaction History',
                child: const TransactionHistory(),
              ),
              SizedBox(height: 120,),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                label: const Text(
                  'Back',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




