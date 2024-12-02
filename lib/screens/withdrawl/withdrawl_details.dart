import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';

class WithdrawalDetails extends StatefulWidget {
  const WithdrawalDetails({super.key});

  @override
  State<WithdrawalDetails> createState() => _WithdrawalDetailsState();
}

class _WithdrawalDetailsState extends State<WithdrawalDetails> {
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
                  '9750',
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  LineIcons.moneyBill,
                  color: Colors.red.shade900,
                ),
                const SizedBox(width: 10),
                Text(
                  'Withdrawal Details',
                  style: TextStyle(
                    color: Colors.red.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Colors.red.shade900),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your withdrawal balance Rs. 0',
                      style: TextStyle(
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      'Withdrawal List',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                PopupMenuButton<String>(
                  position: PopupMenuPosition.under,
                  itemBuilder: (context) {
                    return [
                      const PopupMenuItem(
                        value: 'None',
                        child: Text('None'),
                      ),
                      const PopupMenuItem(
                        value: 'Fulfilled',
                        child: Text('Fulfilled'),
                      ),
                      const PopupMenuItem(
                        value: 'In Progress',
                        child: Text('In Progress'),
                      ),
                      const PopupMenuItem(
                        value: 'Pending',
                        child: Text('Pending'),
                      ),
                      const PopupMenuItem(
                        value: 'Denied',
                        child: Text('Denied'),
                      ),
                      const PopupMenuItem(
                        value: 'Under Verification',
                        child: Text('Under Verification'),
                      ),
                      const PopupMenuItem(
                        value: 'Cancelled By Me',
                        child: Text('Cancelled By Me'),
                      ),
                    ];
                  },
                  child: const Icon(Icons.filter_alt),
                ),
              ],
            ),
          ),
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: 0,
          //     itemBuilder: (context, index) {
          //       return const WithdrawalCard();
          //     },
          //   ),
          // ),
          const SizedBox(
            height: 300,
          ),
          const Center(
            child: Text('Nothing here...'),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }
}

class WithdrawalCard extends StatelessWidget {
  const WithdrawalCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black38),
          borderRadius: BorderRadius.circular(5),
        ),
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  DefaultTextStyle(
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Withdrawl Id'),
                        Text('Request Time'),
                        Text('Amount'),
                        Text('Status'),
                        Text('Reason'),
                        Text('Action'),
                        Text('Transfer Via'),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(width: 50),
              Column(
                children: [
                  DefaultTextStyle(
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(':   75612312'),
                        Text(':   27 December'),
                        Text(':   Rs. 1500'),
                        Text(
                          ':   FULFILLED',
                          style: TextStyle(color: Colors.green),
                        ),
                        Text(':   '),
                        Text(':   -'),
                        Text(':   Transfer Via'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
