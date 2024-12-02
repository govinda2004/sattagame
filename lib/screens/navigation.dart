import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/screens/addcash.dart';
import 'package:rummy/screens/leaderboard.dart';
import 'package:rummy/screens/lobby/lobby.dart';
import 'package:rummy/screens/promotion/promotions.dart';
import 'package:rummy/screens/refer%20earn/referearn.dart';

import '../custom/my_drawer.dart';
import '../repository/coupon.dart';

class Navigation extends StatefulWidget {
  final int index;
  final int? index2;
  const Navigation({super.key, required this.index, this.index2});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  var body = [];

  int index = 2;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    index = widget.index;
    Coupon.getAllCoupons();
    body = [
      const Promotions(),
      const Leaderboard(
        fromMenu: false,
      ),
      Lobby(
        index: widget.index2 ?? 1,
      ),
      const ReferAndEarn(),
      const Drawer(),
    ];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: onWillPop,
        child: Scaffold(
          key: _scaffoldKey,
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
                      '0',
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
          endDrawer: const MyDrawer(),
          body: body[index],
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 183, 181, 181),
                  blurRadius: 10.0,
                ),
              ],
            ),
            child: BottomNavigationBar(
              onTap: (value) {
                index = 4;
                if (index == value) {
                  _scaffoldKey.currentState!.openEndDrawer();
                } else {
                  index = value;
                  setState(() {});
                }
              },
              type: BottomNavigationBarType.fixed,
              currentIndex: index,
              selectedItemColor: const Color.fromARGB(255, 125, 16, 8),
              unselectedItemColor: Colors.black,
              selectedIconTheme: const IconThemeData(
                color: Color.fromARGB(255, 125, 16, 8),
              ),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedFontSize: 10,
              unselectedFontSize: 10,
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/announce.svg',
                    height: 20,
                  ),
                  activeIcon: SvgPicture.asset(
                    'assets/announce.svg',
                    height: 20,
                    color: const Color.fromARGB(255, 125, 16, 8),
                  ),
                  label: 'Promotions',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/star badge.svg',
                    height: 20,
                  ),
                  activeIcon: SvgPicture.asset(
                    'assets/star badge.svg',
                    height: 20,
                    color: const Color.fromARGB(255, 125, 16, 8),
                  ),
                  label: 'Leaderboard',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/heart.svg',
                    height: 20,
                  ),
                  activeIcon: SvgPicture.asset(
                    'assets/heart.svg',
                    height: 20,
                    color: const Color.fromARGB(255, 125, 16, 8),
                  ),
                  label: 'Lobby',
                ),
                BottomNavigationBarItem(
                  label: 'Refer & Earn',
                  activeIcon: Image.asset(
                    'assets/Asset 24.png',
                    height: 20,
                    color: const Color.fromARGB(255, 125, 16, 8),
                  ),
                  icon: Image.asset(
                    'assets/Asset 25.png',
                    height: 20,
                  ),
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.menu),
                  activeIcon: Icon(
                    Icons.menu,
                    color: Color(0xffD1251B),
                  ),
                  label: 'Menu',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
