import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:rummy/screens/register.dart';
import 'package:share_plus/share_plus.dart';

import '../repository/authentication.dart';
import '../repository/wallet.dart';
import '../screens/inbox.dart';
import '../screens/kyc.dart';
import '../screens/leaderboard.dart';
import '../screens/profile/profile.dart';
import '../screens/withdrawl/withdrawl.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        width: 270,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                offset: const Offset(0, 3),
                blurRadius: 8.0,
                spreadRadius: 2.0,
              ),
            ],
          ),
          child: Column(
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.shade100,
                      blurRadius: 5.0,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  onTap: () {
                    Get.to(() => const Profile());
                  },
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 125, 16, 8),
                    radius: 25,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  title: Obx(() {
                    final player = playerData.value?["player"];
                    final walletData = wallet["Wallets"];
                    final totalcash = walletData["totalRealBalance"];
                    final chips =  walletData["totalFunChips"].toString();

                    return Text(
                      player != null
                          ? 'User Name: ${player["firstName"] ?? ""} ${player["lastName"] ?? ""}\nCash: Rs.${totalcash.toStringAsFixed(2)}\nChips: $chips'
                          : 'User Name: Loading...\nCash: Rs.0.0\nChips: 0',
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }),
                ),
              ),
              // const Divider(),

              // Menu Options
              Expanded(
                child: ListView(
                  children: [
                    _buildMenuItem(
                      icon: Icons.person,
                      text: "KYC",
                      onTap: () {
                        Get.to(() => const KYC());
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.money,
                      text: "Withdrawal",
                      onTap: () {
                        Get.to(() => Withdrawl());
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.inbox,
                      text: "Inbox",
                      onTap: () {
                        Get.to(() => const Inbox());
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.leaderboard_outlined,
                      text: "Leaderboard",
                      onTap: () {
                        Get.to(() => const Leaderboard(fromMenu: true));
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.share,
                      text: "Share App",
                      onTap: () {
                        Share.share(
                          'Check out my app: https://example.com',
                          subject: 'Look what I made!',
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.exit_to_app_outlined,
                      text: "Log Out",
                      onTap: () async {
                        showLogoutPopup(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void showLogoutPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: const [
            Icon(
              Icons.logout,
              color: Colors.orange,
            ),
            SizedBox(width: 8),
            Text(
              'Logout',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 125, 16, 8),
              ),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to logout?',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () async{
                  Navigator.pop(context);
                },
                child: const Text(
                  ' No ',
                  style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                ),
              ),
              SizedBox(width: 26,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 125, 16, 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () async{
                  await GetStorage().erase();
                  Get.offAll(() => Register(isLogin: false));
                },
                child: const Text(
                  ' Yes ',
                  style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildMenuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              offset: const Offset(0, 2),
              blurRadius: 6.0,
            ),
          ],
        ),
        child: ListTile(
          onTap: onTap,
          leading: Icon(
            icon,
            color: Color.fromARGB(255, 125, 16, 8),
            size: 25,
          ),
          title: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.black54,
            size: 18,
          ),
        ),
      ),
    );
  }
}
