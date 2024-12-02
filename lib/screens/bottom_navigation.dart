import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rummy/screens/navigation.dart';

class CustomBottomNavigation extends StatefulWidget {
  final int index;
  final GlobalKey<ScaffoldState> myKey;
  const CustomBottomNavigation({
    super.key,
    required this.index,
    required this.myKey,
  });

  @override
  State<CustomBottomNavigation> createState() => _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  int index = 2;

  @override
  void initState() {
    super.initState();
    index = widget.index;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
            log('inside drawer');
            widget.myKey.currentState?.openEndDrawer();
          } else {
            index = value;
            if (index == 0) {
              Get.offAll(() => Navigation(index: value));
            } else if (index == 1) {
              Get.offAll(() => Navigation(index: value));
            } else if (index == 2) {
              Get.offAll(() => Navigation(index: value));
            } else if (index == 3) {
              Get.offAll(() => Navigation(index: value));
            }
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
    );
  }
}
