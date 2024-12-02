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
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          bottom: 5,
          top: 5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Real Cash',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Balance',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'In App Amount',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Deposit Balance',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Withdrawable Balance',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'PendingWithdrawals',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Loyalty Points',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Bonus',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Total Eligible Bonus',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Bonus Earned So Far',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Bonus Code',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Bonus Code',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Expires In',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Tournament Tickets',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Available Tickets',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Practice Chips',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Available Chips',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'In Play Chips',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Total Chips',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      ':',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rs. ${wallet["Wallets"]["totalRealBalance"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Rs. ${wallet["Wallets"]["realDepositBalance"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Rs. ${wallet["Wallets"]["realDepositBalance"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Rs. ${wallet["Wallets"]["realWithdrawlBalance"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Rs. ${wallet["Wallets"]["realPendingWithdrawl"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '0',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      'Rs. 0',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      'Rs. 0',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      'N/A',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      'N/A',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '0',
                      style: TextStyle(fontSize: 12),
                    ),
                    const Text(
                      '',
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(
                      '${wallet["Wallets"]["availableFunChips"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      '${wallet["Wallets"]["inPlayFunChips"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      '${wallet["Wallets"]["totalFunChips"]}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  children: [
                    const Text(''),
                    const Text(''),
                    InkWell(
                      onTap: () {},
                      child: const Text(
                        'Deposit Limits',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => const AccountFaqs());
                      },
                      child: const Text(
                        'Know More',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    const Text(''),
                    InkWell(
                      onTap: () {},
                      child: const Text(
                        'Know More',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => const AccountFaqs());
                      },
                      child: const Text(
                        'Reload Chips',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const Text(''),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
