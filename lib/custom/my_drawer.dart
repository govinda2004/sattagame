import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:rummy/screens/register.dart';
import 'package:share_plus/share_plus.dart';

import '../repository/authentication.dart';
import '../screens/inbox.dart';
import '../screens/kyc.dart';
import '../screens/leaderboard.dart';
import '../screens/profile/profile.dart';
import '../screens/withdrawl/withdrawl.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        width: 250,
        child: SizedBox(
          width: 200,
          child: Column(
            children: [
              // const SizedBox(height: 20),
              ListTile(
                onTap: () {
                  Get.to(() => const Profile());
                },
                tileColor: const Color.fromARGB(255, 207, 205, 205),
                leading: const Icon(
                  Icons.person,
                  color: Colors.black,
                  size: 40,
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                title: Text(
                  '${data['playerId'] ?? ''}\nCash: Rs.0.0\nChips: 9750',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              ListTile(
                onTap: () {
                  if (playerData.value["player"]["kyc"] == "verified") {
                    Get.to(() => const KYC());
                  } else {
                    Fluttertoast.showToast(msg: "KYC is already verified");
                  }
                },
                leading: const Icon(
                  Icons.person,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'KYC',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: playerData.value["player"]["kyc"] == "verified"
                    ? const Icon(
                        Icons.verified_user,
                        color: Colors.green,
                      )
                    : null,
              ),
              const Divider(),
              ListTile(
                onTap: () {
                  Get.to(() => Withdrawl());
                },
                leading: const Icon(
                  Icons.money,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'Withdrawal',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              ListTile(
                onTap: () {
                  Get.to(() => const Inbox());
                },
                leading: const Icon(
                  Icons.inbox,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'Inbox',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              ListTile(
                onTap: () {
                  Get.to(() => const Leaderboard(
                        fromMenu: true,
                      ));
                },
                leading: const Icon(
                  Icons.leaderboard_outlined,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'Leaderboard',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              // ListTile(
              //   onTap: () {
              //     Get.to(() => LoyaltyPoints());
              //   },
              //   leading: const Icon(
              //     Icons.podcasts,
              //     color: Colors.black,
              //     size: 25,
              //   ),
              //   title: const Text(
              //     'Loyalty Points',
              //     style: TextStyle(
              //       color: Colors.black,
              //       fontSize: 13,
              //       fontWeight: FontWeight.bold,
              //     ),
              //   ),
              // ),
              // const Divider(),
              ListTile(
                onTap: () {
                  Share.share(
                    'check out my website https://example.com',
                    subject: 'Look what I made!',
                  );
                },
                leading: const Icon(
                  Icons.share,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'Share App',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              ListTile(
                onTap: () async {
                  await GetStorage().erase();
                  Get.offAll(() => Register(isLogin: false));
                },
                leading: const Icon(
                  Icons.exit_to_app_outlined,
                  color: Colors.black,
                  size: 25,
                ),
                title: const Text(
                  'Log Out',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
