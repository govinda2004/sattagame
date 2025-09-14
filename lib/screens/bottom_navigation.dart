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
      child: Container(
        height:55,
        margin: EdgeInsets.only(left: 10, right: 10, bottom: 6),
        padding: EdgeInsets.all(0),
        decoration: BoxDecoration(
          // color: Colors.red[400],
          color: Color.fromARGB(255, 125, 16, 8),
          borderRadius: BorderRadius.circular(40), // Rounded corners
        ),
        // decoration: const BoxDecoration(
        //   boxShadow: [
        //     BoxShadow(
        //       color: Color.fromARGB(255, 183, 181, 181),
        //       blurRadius: 10.0,
        //     ),
        //   ],
        // ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          iconSize: 24,
          elevation: 0,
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
          selectedItemColor:  Colors.orange,
          unselectedItemColor: Colors.white,
          selectedIconTheme: const IconThemeData(
            color: Colors.orange,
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
                color:  Colors.white,
              ),
              activeIcon: SvgPicture.asset(
                'assets/announce.svg',
                height: 20,
                color:  Colors.orange,
              ),
              label: 'Promotions',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/star badge.svg',
                height: 20,
                color:  Colors.white,
              ),
              activeIcon: SvgPicture.asset(
                'assets/star badge.svg',
                height: 20,
                color: Colors.orange,
              ),
              label: 'Leaderboard',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/heart.svg',
                height: 20,
                color:  Colors.white,
              ),
              activeIcon: SvgPicture.asset(
                'assets/heart.svg',
                height: 20,
                color: Colors.orange,
              ),
              label: 'Lobby',
            ),
            BottomNavigationBarItem(
              label: 'Refer & Earn',
              activeIcon: Image.asset(
                'assets/Asset 24.png',
                height: 20,
                color: Colors.orange,
              ),
              icon: Image.asset(
                'assets/Asset 25.png',
                height: 20,
                color:  Colors.white,
              ),
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.menu),
              activeIcon: Icon(
                Icons.menu,
                color: Colors.orange,
              ),
              label: 'Menu',
            ),
          ],
        ),
      ),
      // BottomNavigationBar(
      //   onTap: (value) {
      //     index = 4;
      //     if (index == value) {
      //       log('inside drawer');
      //       widget.myKey.currentState?.openEndDrawer();
      //     } else {
      //       index = value;
      //       if (index == 0) {
      //         Get.offAll(() => Navigation(index: value));
      //       } else if (index == 1) {
      //         Get.offAll(() => Navigation(index: value));
      //       } else if (index == 2) {
      //         Get.offAll(() => Navigation(index: value));
      //       } else if (index == 3) {
      //         Get.offAll(() => Navigation(index: value));
      //       }
      //     }
      //   },
      //   type: BottomNavigationBarType.fixed,
      //   currentIndex: index,
      //   selectedItemColor: const Color.fromARGB(255, 125, 16, 8),
      //   unselectedItemColor: Colors.black,
      //   selectedIconTheme: const IconThemeData(
      //     color: Color.fromARGB(255, 125, 16, 8),
      //   ),
      //   showSelectedLabels: true,
      //   showUnselectedLabels: true,
      //   selectedFontSize: 10,
      //   unselectedFontSize: 10,
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: SvgPicture.asset(
      //         'assets/announce.svg',
      //         height: 20,
      //       ),
      //       activeIcon: SvgPicture.asset(
      //         'assets/announce.svg',
      //         height: 20,
      //         color: const Color.fromARGB(255, 125, 16, 8),
      //       ),
      //       label: 'Promotions',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: SvgPicture.asset(
      //         'assets/star badge.svg',
      //         height: 20,
      //       ),
      //       activeIcon: SvgPicture.asset(
      //         'assets/star badge.svg',
      //         height: 20,
      //         color: const Color.fromARGB(255, 125, 16, 8),
      //       ),
      //       label: 'Leaderboard',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: SvgPicture.asset(
      //         'assets/heart.svg',
      //         height: 20,
      //       ),
      //       activeIcon: SvgPicture.asset(
      //         'assets/heart.svg',
      //         height: 20,
      //         color: const Color.fromARGB(255, 125, 16, 8),
      //       ),
      //       label: 'Lobby',
      //     ),
      //     BottomNavigationBarItem(
      //       label: 'Refer & Earn',
      //       activeIcon: Image.asset(
      //         'assets/Asset 24.png',
      //         height: 20,
      //         color: const Color.fromARGB(255, 125, 16, 8),
      //       ),
      //       icon: Image.asset(
      //         'assets/Asset 25.png',
      //         height: 20,
      //       ),
      //     ),
      //     const BottomNavigationBarItem(
      //       icon: Icon(Icons.menu),
      //       activeIcon: Icon(
      //         Icons.menu,
      //         color: Color(0xffD1251B),
      //       ),
      //       label: 'Menu',
      //     ),
      //   ],
      // ),
    );
  }
}
