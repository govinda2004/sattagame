import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/screens/refer%20earn/contacts.dart';
import 'package:rummy/screens/refer%20earn/track_bonus.dart';
import 'package:rummy/styles/styles.dart';
import 'package:share_plus/share_plus.dart';
import 'package:share_whatsapp/share_whatsapp.dart';

class ReferAndEarn extends StatelessWidget {
  const ReferAndEarn({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Image.asset(
                    'assets/Asset 24.png',
                    height: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Refer & Earn',
                    style: boldTextStyle.copyWith(
                      fontSize: 18,
                      color: const Color(0xffD1251B),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: Color(0xffD1251B),
              thickness: 2,
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'How it Works',
                style: textStyle1.copyWith(
                  fontSize: 26,
                  color: const Color(0xffD1251B),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Earn Rs. 1000 as a referral bonus, and your friend will also get Rs. 1000 bonus on joining!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Share Now',
                style: textStyle1.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xffD1251B),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Import your contacts',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        Get.offAll(() => const Contacts());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.orange.shade900),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/contact.svg',
                              color: Colors.orange.shade900,
                              height: 24,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Invite Friends',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.orange.shade900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'OR',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        final referralCode = playerData != null && playerData["player"] != null
                            ? playerData["player"]["referralCode"] ?? "G4RFD5Y4"
                            : "G4RFD5Y4";

                        ShareWhatsapp().shareText(
                            'https://play.google.com/store/apps/details?id=com.indev.afhc\nReferal ID: $referralCode');

                        // ShareWhatsapp().shareText('https://play.google.com/store/apps/details?id=com.indev.afhc\nReferal ID: ${playerData["player"]["referralCode"] ?? "G4RFD5Y4"}');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xff13A518),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              LineIcons.whatSApp,
                              color: Colors.white,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Whatsapp Friends',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        final referralCode = playerData != null && playerData["player"] != null
                            ? playerData["player"]["referralCode"] ?? "G4RFD5Y4"
                            : "G4RFD5Y4";
                        Share.share(
                          'Download the Newton Rummy App and use this referral code to get a discount ${referralCode}',
                          subject: 'Check this out!',
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.share, color: Colors.orange),
                          SizedBox(width: 8),
                          Text(
                            'Share via',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.orange,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.orange
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                Get.offAll(() => const TrackBonus());
              },
              leading: const Icon(
                Icons.track_changes,
                size: 24,
                color: Colors.orange,
              ),
              title: const Text(
                'Track your Bonus',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Colors.black,
              ),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return SingleChildScrollView(
  //     child: Column(
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: Row(
  //             children: [
  //               SizedBox(
  //                 height: 25,
  //                 child: Image.asset('assets/Asset 24.png'),
  //               ),
  //               const SizedBox(
  //                 width: 10,
  //               ),
  //               Text(
  //                 'Refer & Earn',
  //                 style: boldTextStyle.copyWith(fontSize: 15),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const Divider(
  //           color: Color(0xffD1251B),
  //           thickness: 2,
  //         ),
  //         const SizedBox(height: 200),
  //         Text(
  //           'How it Works',
  //           style: textStyle1.copyWith(
  //             fontSize: 25,
  //             color: const Color(0xffD1251B),
  //             fontWeight: FontWeight.w400,
  //           ),
  //         ),
  //         const Padding(
  //           padding: EdgeInsets.all(8.0),
  //           child: Text(
  //             'You will get Rs. 1000 as a referral bonus and your friend will get Rs. 1000 bonus on joining us.',
  //             textAlign: TextAlign.center,
  //             style: TextStyle(color: Colors.black),
  //           ),
  //         ),
  //         Text(
  //           'Share Now',
  //           style: textStyle1.copyWith(
  //             fontSize: 16,
  //             fontWeight: FontWeight.w400,
  //             color: const Color(0xffD1251B),
  //           ),
  //         ),
  //         Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: Container(
  //             // height: ,
  //             width: MediaQuery.of(context).size.width - 30,
  //             decoration: BoxDecoration(
  //               color: const Color.fromARGB(255, 247, 239, 239),
  //               border: Border.all(color: Colors.grey.shade300),
  //             ),
  //             child: Column(
  //               children: [
  //                 const Padding(
  //                   padding: EdgeInsets.all(8.0),
  //                   child: Text(
  //                     'Import your contacts',
  //                     style: TextStyle(
  //                       color: Colors.black,
  //                       fontSize: 12,
  //                       fontWeight: FontWeight.bold,
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: InkWell(
  //                     onTap: () {
  //                       Get.offAll(() => const Contacts());
  //                     },
  //                     child: Container(
  //                       width: 200,
  //                       height: 50,
  //                       decoration: BoxDecoration(
  //                         color: Colors.orange.shade100,
  //                         border: Border.all(color: Colors.orange.shade900),
  //                       ),
  //                       child: Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           // Icon(
  //                           //   Icons.contacts,
  //                           //   color: Colors.orange.shade900,
  //                           // ),
  //                           SvgPicture.asset(
  //                             'assets/contact.svg',
  //                             color: Colors.orange.shade900,
  //                             height: 24,
  //                           ),
  //                           const SizedBox(
  //                             width: 4,
  //                           ),
  //                           Text(
  //                             'Invite Friends',
  //                             style: TextStyle(color: Colors.orange.shade900),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 const DefaultTextStyle(
  //                   style: TextStyle(color: Colors.grey),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       Text('------------------------- '),
  //                       Text('OR'),
  //                       Text(' -------------------------'),
  //                     ],
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: InkWell(
  //                     onTap: () {
  //                       ShareWhatsapp().shareText('some text');
  //                     },
  //                     child: Container(
  //                       width: 200,
  //                       height: 50,
  //                       decoration: const BoxDecoration(
  //                         color: Color.fromARGB(255, 19, 165, 24),
  //                       ),
  //                       child: const Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Icon(
  //                             LineIcons.whatSApp,
  //                             color: Colors.white,
  //                           ),
  //                           SizedBox(
  //                             width: 4,
  //                           ),
  //                           Text(
  //                             'Whatsapp Friends',
  //                             style: TextStyle(color: Colors.white),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: InkWell(
  //                     onTap: () {
  //                       Share.share(
  //                         'Download the Newton Rummy App and use this referral code to get a discount ${playerData["player"]["referralCode"]}',
  //                         subject: 'Look what I made!',
  //                       );
  //                     },
  //                     child: const Center(
  //                       child: Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Icon(Icons.share),
  //                           Text(
  //                             'Share via',
  //                             style: TextStyle(
  //                                 decoration: TextDecoration.underline),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         // const Divider(),
  //         // SizedBox(
  //         //   height: 30,
  //         //   child: ListTile(
  //         //     onTap: () {
  //         //       Get.offAll(() => const Navigation(index: 1));
  //         //     },
  //         //     style: ListTileStyle.drawer,
  //         //     leading: const Icon(
  //         //       Icons.leaderboard,
  //         //       size: 20,
  //         //       color: Colors.black,
  //         //     ),
  //         //     title: const Text(
  //         //       'Referrals Leaderboard',
  //         //       style: TextStyle(color: Colors.black),
  //         //     ),
  //         //     trailing: const Icon(
  //         //       Icons.arrow_forward_ios,
  //         //       size: 20,
  //         //       color: Colors.black,
  //         //     ),
  //         //   ),
  //         // ),
  //         SizedBox(
  //           height: MediaQuery.of(context).size.height * 0.05,
  //         ),
  //         const Divider(),
  //         SizedBox(
  //           child: ListTile(
  //             onTap: () {
  //               Get.offAll(() => const TrackBonus());
  //             },
  //             style: ListTileStyle.drawer,
  //             leading: const Icon(
  //               Icons.browser_not_supported,
  //               size: 20,
  //               color: Colors.black,
  //             ),
  //             title: const Text(
  //               'Track your Bonus',
  //               style: TextStyle(color: Colors.black),
  //             ),
  //             trailing: const Icon(
  //               Icons.arrow_forward_ios,
  //               size: 20,
  //               color: Colors.black,
  //             ),
  //           ),
  //         ),
  //         const Divider(),
  //       ],
  //     ),
  //   );
  // }
}
