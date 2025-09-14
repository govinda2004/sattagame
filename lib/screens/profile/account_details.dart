import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/repository/wallet.dart';
import 'package:rummy/screens/profile/account_faq.dart';
class AccountDetails extends StatelessWidget {
  const AccountDetails({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  buildRow('Real Cash', 'Total: ${wallet["Wallets"]["totalRealBalance"]}', isBold: true),
                  const Divider(color: Color.fromARGB(255, 125, 16, 8),),
                  buildRow(
                      'In App Amount', wallet["Wallets"]["realDepositBalance"]),
                  buildRow(
                      'Deposit Balance', wallet["Wallets"]["realDepositBalance"]),
                  buildRow('Withdrawable Balance',
                      wallet["Wallets"]["realWithdrawlBalance"]),
                  buildRow(
                      'Pending Withdrawals', wallet["Wallets"]["realPendingWithdrawl"]),
                  const Divider(color: Color.fromARGB(255, 125, 16, 8),),
                  // buildRow('Loyalty Points', '0', isBold: true),
                  buildRow('Bonus', 'Total: ${wallet["Wallets"]["totalBonus"]}', isBold: true),
                  const Divider(color: Color.fromARGB(255, 125, 16, 8),),
                  buildRow('Total Eligible Bonus', 'Rs. ${wallet["Wallets"]["activeBonus"]}'),
                  buildRow('Bonus Earned So Far', 'Rs. ${wallet["Wallets"]["releaseBonus"]}'),
                  buildRow('Pending Bonus', 'Rs. ${wallet["Wallets"]["pendingBonus"]}'),
                  buildRow('Expires In', '${wallet["Wallets"]["expiresIn"]} Min'),
                  const Divider(color: Color.fromARGB(255, 125, 16, 8),),
                  // buildRow('Tournament Tickets', 'Available: 0', isBold: true),
                  buildRow('Practice Chips', '${wallet["Wallets"]["practiceChips"]}', isBold: true),
                  const Divider(color: Color.fromARGB(255, 125, 16, 8),),
                  buildRow('Available Chips',
                      '${wallet["Wallets"]["availableFunChips"]}'),
                  buildRow('In Play Chips',
                      '${wallet["Wallets"]["inPlayFunChips"]}'),
                  buildRow('Total Chips',
                      '${wallet["Wallets"]["totalFunChips"]}'),
                ],
              ),
            ),
            // const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildActionButton(
                  label: 'Deposit Limits',
                  color: Colors.orange,
                  onTap: () {},
                ),
                buildActionButton(
                  label: 'Know More',
                  color: Colors.red,
                  onTap: () {
                    Get.to(() => const AccountFaqs());
                  },
                ),
                buildActionButton(
                  label: 'Reload Chips',
                  color: Colors.blue,
                  onTap: () {
                    Get.to(() => const AccountFaqs());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRow(String title, dynamic value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: Colors.black87,
            ),
          ),
          Text(
            value is String ? value : 'Rs. $value',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isBold ? Colors.black : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionButton(
      {required String label, required Color color, required Function() onTap}) {
    return Container(
      padding: EdgeInsets.only(left: 12,right: 12,top: 10,bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
    //   ElevatedButton(
    //   onPressed: onTap,
    //   style: ElevatedButton.styleFrom(
    //     backgroundColor: color,
    //     shape: RoundedRectangleBorder(
    //       borderRadius: BorderRadius.circular(20),
    //     ),
    //   ),
    //   child: Text(
    //     label,
    //     style: const TextStyle(
    //       fontSize: 12,
    //       fontWeight: FontWeight.bold,
    //       color: Colors.white,
    //     ),
    //   ),
    // );
  }
}

// class AccountDetails extends StatelessWidget {
//   const AccountDetails({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.only(
//           left: 20,
//           bottom: 5,
//           top: 5,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Real Cash',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Total Balance',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'In App Amount',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Deposit Balance',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Withdrawable Balance',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'PendingWithdrawals',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Loyalty Points',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'Bonus',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'Total Eligible Bonus',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Bonus Earned So Far',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Bonus Code',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Bonus Code',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Expires In',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Tournament Tickets',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'Available Tickets',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Practice Chips',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'Available Chips',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'In Play Chips',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Total Chips',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 20),
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       ':',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Rs. ${wallet["Wallets"]["totalRealBalance"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Rs. ${wallet["Wallets"]["realDepositBalance"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Rs. ${wallet["Wallets"]["realDepositBalance"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Rs. ${wallet["Wallets"]["realWithdrawlBalance"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       'Rs. ${wallet["Wallets"]["realPendingWithdrawl"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '0',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       'Rs. 0',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       'Rs. 0',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       'N/A',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       'N/A',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '0',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     const Text(
//                       '',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '${wallet["Wallets"]["availableFunChips"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '${wallet["Wallets"]["inPlayFunChips"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     Text(
//                       '${wallet["Wallets"]["totalFunChips"]}',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 Column(
//                   children: [
//                     const Text(''),
//                     const Text(''),
//                     InkWell(
//                       onTap: () {},
//                       child: const Text(
//                         'Deposit Limits',
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: 10,
//                           decoration: TextDecoration.underline,
//                         ),
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(() => const AccountFaqs());
//                       },
//                       child: const Text(
//                         'Know More',
//                         style: TextStyle(
//                           color: Colors.red,
//                           fontSize: 10,
//                           decoration: TextDecoration.underline,
//                         ),
//                       ),
//                     ),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     const Text(''),
//                     InkWell(
//                       onTap: () {},
//                       child: const Text(
//                         'Know More',
//                         style: TextStyle(
//                           color: Colors.red,
//                           fontSize: 10,
//                           decoration: TextDecoration.underline,
//                         ),
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(() => const AccountFaqs());
//                       },
//                       child: const Text(
//                         'Reload Chips',
//                         style: TextStyle(
//                           color: Colors.red,
//                           fontSize: 10,
//                           decoration: TextDecoration.underline,
//                         ),
//                       ),
//                     ),
//                     const Text(''),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
