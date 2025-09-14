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
import '../repository/wallet.dart';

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
            elevation: 0,
            backgroundColor: Colors.transparent,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 125, 16, 8), Color(0xFFFDE6AB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                'assets/logo without background.png',
                height: 40,
                width: 40,
              ),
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
                needShadow: true, // Adds subtle shadow for the button
              ),
            ],
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(height: 10,),
                // Text(
                //   'Chips',
                //   style: const TextStyle(
                //     color: Colors.white70,
                //     fontSize: 12,
                //     fontWeight: FontWeight.w500,
                //   ),
                // ),
                // const SizedBox(height: 2),
                Obx(() {
                  final walletData = wallet["Wallets"];
                  final isLoading =  walletData == null;

                  return isLoading
                      ? const Center(
                    child: SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                  )
                      : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Chips',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            walletData["totalFunChips"].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                        ],
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.refresh_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        onPressed: () {
                          Wallet.getWalletDetails();
                        },
                      ),
                    ],
                  );
                }),
              ],
            ),
            iconTheme: const IconThemeData(
              color: Colors.white, // Adjusted color for menu icon
            ),
          ),
            endDrawer: const MyDrawer(),
          body: body[index],
          bottomNavigationBar: Container(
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
                  _scaffoldKey.currentState!.openEndDrawer();
                } else {
                  index = value;
                  setState(() {});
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
        ),
      ),
    );
  }
}
