// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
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
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo without background.png'),
        ),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      endDrawer: const MyDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CustomExpandableTile(
              expanded: false,
              text: 'Account Details',
              child: AccountDetails(),
            ),
            CustomExpandableTile(
              expanded: false,
              text: 'Profile Details',
              child: ProfileDetails(),
            ),
            const CustomExpandableTile(
              expanded: false,
              text: 'Personal Details',
              child: PersonalDetails(),
            ),
            const CustomExpandableTile(
              expanded: false,
              text: 'Preferences',
              child: Preferences(),
            ),
            const CustomExpandableTile(
              expanded: false,
              text: 'Transaction History',
              child: TransactionHistory(),
            ),
            // CustomExpandableTile(
            //   expanded: false,
            //   text: 'Responsible Gaming',
            //   child: Container(),
            // ),
          ],
        ),
      ),
      // bottomNavigationBar: CustomBottomNavigation(
      //   index: 6,
      //   myKey: _scaffoldKey,
      // ),
    );
  }
}
