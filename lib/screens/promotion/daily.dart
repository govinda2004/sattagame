// ignore_for_file: import_of_legacy_library_into_null_safe

import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:rummy/screens/promotion/calculate_points.dart';

import '../../custom/custom_elevated_button.dart';
import '../leaderboard.dart';

class Daily extends StatefulWidget {
  const Daily({
    Key? key,
  }) : super(key: key);

  @override
  State<Daily> createState() => _DailyState();
}

class _DailyState extends State<Daily> {
  double value3 = 10;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
        left: 16,
        right: 16,
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 55, 5, 1),
              Color.fromARGB(255, 84, 8, 2),
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: EasyRichText(
                'Win from Rs. 20,000 within hours.',
                defaultStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                patternList: [
                  EasyRichTextPattern(
                    targetString: 'Rs. 20,000',
                    style: TextStyle(
                      color: Colors.yellow[800],
                    ),
                  ),
                ],
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomCard(
                  icon: 'assets/1.png',
                  text: 'Price\n75,000',
                  color: Color.fromARGB(255, 50, 9, 6),
                ),
                CustomCard(
                  icon: 'assets/2.png',
                  text: 'Enter Criteria\nDeposit Min\n500',
                  color: Color.fromARGB(255, 50, 9, 6),
                ),
                CustomCard(
                  icon: 'assets/3.png',
                  text: 'Duration\n20Nov - 28 Nov',
                  color: Color.fromARGB(255, 50, 9, 6),
                ),
                CustomCard(
                  icon: 'assets/4.png',
                  text: 'Price\n75,000',
                  color: Color.fromARGB(255, 50, 9, 6),
                ),
              ],
            ),
            CustomButton(
              text: 'Opt-In Now',
              onPress: () {},
              size: const Size(130, 30),
              needShadow: false,
              color: Colors.amber[200],
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                '*Opt-In Mandatory to join leaderboard',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                clipBehavior: Clip.antiAlias,
                margin: EdgeInsets.zero,
                child: ExpansionTile(
                  collapsedBackgroundColor: Colors.white,
                  collapsedTextColor: const Color(0xffD1251B),
                  collapsedIconColor: const Color(0xffD1251B),
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: const Color(0xffD1251B),
                  title: const Text('How to Play?'),
                  children: [
                    Image.asset('assets/promotion/how to play.jpeg'),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                clipBehavior: Clip.antiAlias,
                margin: EdgeInsets.zero,
                child: const ExpansionTile(
                  collapsedBackgroundColor: Colors.white,
                  collapsedTextColor: Color(0xffD1251B),
                  collapsedIconColor: Color(0xffD1251B),
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: Color(0xffD1251B),
                  title: Text('Calculate your Points?'),
                  children: [
                    CalculatePoints(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                clipBehavior: Clip.antiAlias,
                margin: EdgeInsets.zero,
                child: ExpansionTile(
                  collapsedBackgroundColor: Colors.white,
                  collapsedTextColor: const Color(0xffD1251B),
                  collapsedIconColor: const Color(0xffD1251B),
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: const Color(0xffD1251B),
                  title: const Text('Terms And Conditions'),
                  children: [
                    Container(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'These are terms and conditions ' * 19,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
