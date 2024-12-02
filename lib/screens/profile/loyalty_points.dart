import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';

class LoyaltyPoints extends StatelessWidget {
  LoyaltyPoints({super.key});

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
          heading(),
          Divider(color: Colors.red.shade900),
          subtitle(),
          centerText(),
          const SizedBox(height: 150),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Loyalty Points Statement',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Know More',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          table(),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }

  Widget table() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Table(
        border: TableBorder.all(),
        textBaseline: TextBaseline.alphabetic,
        children: const [
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
          TableRow(
            children: [
              Text('Date'),
              Text('Type'),
              Text('details'),
              Text('LP\'s'),
            ],
          ),
        ],
      ),
    );
  }

  Padding centerText() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: EasyRichText(
          'Upgrade to CLUB DIAMOND\nby earning only 3593 more point(s)',
          textAlign: TextAlign.center,
          patternList: [
            EasyRichTextPattern(
              targetString: 'Upgrade to',
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            EasyRichTextPattern(
              targetString: 'CLUB DIAMOND',
              style: TextStyle(
                color: Colors.red.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  SizedBox subtitle() {
    return const SizedBox(
      height: 35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomLoyaltyPoint(),
          VerticalDivider(),
          CustomLoyaltyPoint(),
          VerticalDivider(),
          CustomLoyaltyPoint(),
        ],
      ),
    );
  }

  Padding heading() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Icon(LineIcons.gamepad),
          const SizedBox(width: 10),
          Text(
            'Loyalty Points',
            style: TextStyle(
              color: Colors.red.shade900,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          CustomButton(
            text: 'Redeem',
            onPress: () {},
            size: const Size(100, 30),
            needShadow: false,
            textSize: 10,
            paddingNeeded: false,
          ),
        ],
      ),
    );
  }
}

class CustomLoyaltyPoint extends StatelessWidget {
  const CustomLoyaltyPoint({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        FlutterLogo(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Loyalty Points',
              style: TextStyle(fontSize: 10),
            ),
            Text(
              '5173',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
