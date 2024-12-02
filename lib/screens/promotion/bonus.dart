// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:page_view_dot_indicator/page_view_dot_indicator.dart';
import 'package:rummy/repository/coupon.dart';
import 'package:rummy/screens/promotion/custom_card.dart';
import 'package:rummy/styles/styles.dart';

import '../../custom/custom_elevated_button.dart';

class Bonus extends StatefulWidget {
  const Bonus({
    Key? key,
  }) : super(key: key);

  @override
  State<Bonus> createState() => _BonusState();
}

class _BonusState extends State<Bonus> {
  double value = 50;
  double bonus = 0;

  @override
  void initState() {
    super.initState();
    Coupon.getAllCoupons();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
        ),
        child: Column(
          children: [
            // const Carousel(height: 100)
            if (coupons['Coupons'] != null)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    coupons['Coupons'].length,
                    (index) => CustomCard(
                      data: coupons['Coupons'][index],
                    ),
                  ),
                ),
              ),
            if (coupons['Coupons'] != null)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PageViewDotIndicator(
                  currentItem: 0,
                  count: coupons['Coupons'].length,
                  unselectedColor: Colors.grey,
                  selectedColor: Colors.black,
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
                  collapsedBackgroundColor: Colors.grey.shade700,
                  collapsedTextColor: Colors.white,
                  collapsedIconColor: Colors.white,
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 125, 16, 8),
                  title: const Text('Bonus Calculator'),
                  children: [
                    Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          Text(
                            'AMOUNT YOU PLAYED: Rs. ${value.toInt()}',
                            style: boldTextStyle1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.black12,
                                  foregroundColor: Colors.white,
                                  radius: 15,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        value--;
                                      });
                                    },
                                    child: const Icon(
                                      Icons.remove,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 250,
                                  child: Slider(
                                    min: 1,
                                    max: 800,
                                    onChanged: (val) {
                                      setState(() {
                                        value = val;
                                      });
                                    },
                                    value: value,
                                    activeColor: Colors.amber[700],
                                  ),
                                ),
                                CircleAvatar(
                                  backgroundColor: Colors.black12,
                                  foregroundColor: Colors.white,
                                  radius: 15,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        value++;
                                      });
                                    },
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CustomButton(
                            text: 'Calculate',
                            onPress: () {
                              bonus = value / 10;
                              setState(() {});
                            },
                            color: Colors.amber[700],
                            size: const Size(150, 50),
                            needShadow: false,
                          ),
                          Text(
                            'Cash Bonus Unlocked:',
                            style: semiboldTextStyle.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 40,
                              width: 100,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                color: Colors.grey,
                              )),
                              child: Center(
                                child: Text('Rs. ${bonus.toStringAsFixed(1)}'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
                  collapsedBackgroundColor: Colors.grey.shade700,
                  collapsedTextColor: Colors.white,
                  collapsedIconColor: Colors.white,
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 125, 16, 8),
                  title: const Text('How to use bonus?'),
                  children: [
                    Image.asset('assets/bonus_img.jpeg'),
                  ],
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(4),
            //       gradient: const LinearGradient(
            //         begin: Alignment.topLeft,
            //         end: Alignment.bottomRight,
            //         colors: [
            //           Color.fromARGB(255, 2, 75, 4),
            //           Color.fromARGB(255, 2, 43, 4),
            //         ],
            //       ),
            //     ),
            //     child: Padding(
            //       padding: const EdgeInsets.all(20.0),
            //       child: InkWell(
            //         onTap: () {
            //           Get.to(() => const RummyStats());
            //         },
            //         child: Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: const [
            //             Text(
            //               'YOUR RUMMY STATS',
            //               style: TextStyle(color: Colors.yellow),
            //             ),
            //             Icon(
            //               Icons.arrow_forward,
            //               size: 15,
            //               color: Colors.white,
            //             ),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
