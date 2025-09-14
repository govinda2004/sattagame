// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:math' as maths;

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/repository/games.dart';
import 'package:share_plus/share_plus.dart';

import '../../RoomChat/RoomChat.dart';
import '../../custom/custom_elevated_button.dart';
import '../../custom/custom_tab_container.dart';
import '../../repository/wallet.dart';
import '../../styles/styles.dart';
import '../addcash.dart';

class Cash extends StatefulWidget {
  const Cash({super.key});

  @override
  State<Cash> createState() => _CashState();
}

class _CashState extends State<Cash> {
  int index = 0;
  int index2 = 0;
  int index3 = 0;
  int index4 = 0;
  List prices = [10000, 5000, 3500, 1000, 500, 100];
  List entry = [2000, 1000, 500, 100, 50, 10];
  double value1 = 50, value2 = 0, value3 = 100.0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Colors.grey[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, top: 5),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        index4 = 0;
                      });
                    },
                    child: CustomTabContainer(
                      index: index4,
                      tabIndex: 0,
                      title: 'RANDOM',
                      border: false,
                      height: 30,
                      width: MediaQuery.of(context).size.width / 2.05,
                      color: const Color.fromARGB(255, 125, 16, 8),
                      textColor: Colors.white,
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(3),
                        topRight: Radius.circular(3),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, top: 5),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        index4 = 1;
                      });
                    },
                    child: CustomTabContainer(
                      index: index4,
                      tabIndex: 1,
                      title: 'PLAY WITH FRIENDS',
                      border: false,
                      height: 30,
                      width: MediaQuery.of(context).size.width / 2.05,
                      color: const Color.fromARGB(255, 125, 16, 8),
                      textColor: Colors.white,
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(3),
                        topRight: Radius.circular(3),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              color: Colors.grey[300],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 4.0, top: 5),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          index = 0;
                        });
                      },
                      child: CustomTabContainer(
                        index: index,
                        tabIndex: 0,
                        title: 'POINTS',
                        border: false,
                        height: 30,
                        width: MediaQuery.of(context).size.width / 3.2,
                        color: Colors.white,
                        textColor: const Color.fromARGB(255, 125, 16, 8),
                        radius: const BorderRadius.only(
                          topLeft: Radius.circular(3),
                          topRight: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      // left: 8.0,
                      top: 5,
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          index = 1;
                        });
                      },
                      child: CustomTabContainer(
                        index: index,
                        tabIndex: 1,
                        title: 'POOL',
                        border: false,
                        height: 30,
                        width: MediaQuery.of(context).size.width / 3.2,
                        color: Colors.white,
                        textColor: const Color.fromARGB(255, 125, 16, 8),
                        radius: const BorderRadius.only(
                          topLeft: Radius.circular(3),
                          topRight: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      right: 3,
                      top: 5,
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          index = 2;
                        });
                      },
                      child: CustomTabContainer(
                        index: index,
                        tabIndex: 2,
                        title: 'DEALS',
                        border: false,
                        height: 30,
                        width: MediaQuery.of(context).size.width / 3.2,
                        color: Colors.white,
                        textColor: const Color.fromARGB(255, 125, 16, 8),
                        radius: const BorderRadius.only(
                          topLeft: Radius.circular(3),
                          topRight: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (index4 == 0) Text("") else Container(
              padding: EdgeInsets.only(left: 16,right: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.orange),
                          ),
                          child: Icon(Icons.person),
                        ),
                      ),
                      Text("You")
                    ],
                  ),
                  Text("v/s",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                  InkWell(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatRoom()),
                      );
                    },
                    child: Column(
                      children: [
                        Material(
                          elevation: 4,
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white,
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.orange),
                            ),
                            child: Icon(Icons.people_alt_rounded),
                          ),
                        ),
                        Text("Friends")
                      ],
                    ),
                  ),
                ],
              ),
            ),
            index == 0 ? Points() : Container(),
            index == 1 ? Pool() : Container(),
            index == 2 ? Deals() : Container(),
            index == 3
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.63,
                    child: ListView(
                      children: List.generate(
                        6,
                        (index) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            child: Container(
                              decoration: BoxDecoration(
                                // border: Border.all(),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Win Upto',
                                              style: semiboldTextStyle,
                                            ),
                                            Text(
                                              'Rs. ${prices[index]}',
                                              style: boldTextStyle,
                                            )
                                          ],
                                        ),
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 15),
                                            child: Text(
                                              'Entry Rs. ${entry[index]}',
                                              style: smallBold,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            child: CustomButton(
                                              text: 'Play Now',
                                              onPress: () {
                                                Get.to(() => const AddCash());
                                              },
                                              size: const Size(100, 30),
                                              needShadow: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          'Deals\n1',
                                          textAlign: TextAlign.center,
                                          style: small,
                                        ),
                                        Text(
                                          'Players\n3',
                                          textAlign: TextAlign.center,
                                          style: small,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }

  Container Deals() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            spreadRadius: 4,
            blurRadius: 10,
            offset: const Offset(4, 8), // Creates the 3D effect
          ),
        ],
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Select Deals',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      index2 = 0;
                    });
                  },
                  child: CustomTabContainer(
                    index: index2,
                    title: '2',
                    height: 40,
                    width: 50,
                    tabIndex: 0,
                    border: true,
                    radius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      index2 = 1;
                    });
                  },
                  child: CustomTabContainer(
                    index: index2,
                    title: '3',
                    tabIndex: 1,
                    height: 40,
                    width: 50,
                    border: true,
                    radius: const BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Entry Fee Rs. ${(value3 + 50).toInt()}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCircleButton(Icons.remove, onTap: () {
                  setState(() {
                    value3--;
                  });
                }),
                SizedBox(
                  width: 250,
                  child: Slider(
                    min: 1,
                    max: 800,
                    onChanged: (value) {
                      setState(() {
                        value3 = value;
                      });
                    },
                    value: value3,
                    activeColor: Colors.green,
                  ),
                ),
                _buildCircleButton(Icons.add, onTap: () {
                  setState(() {
                    value3++;
                  });
                }),
              ],
            ),
          ),
          CustomButton(
            text: index4 == 0
                ? wallet["Wallets"]["totalRealBalance"] <= 0
                    ? 'Add Cash'
                    : "Play"
                : "Create Room",
            icon: index4 == 0
                ? wallet["Wallets"]["totalRealBalance"] <= 0
                    ? 'assets/Asset 14.svg'
                    : null
                : null,
            size: const Size(150, 50),
            textSize: 18,
            onPress: () {
              if (index4 == 0) {
                Get.to(() => const AddCash());
              } else {
                showGameCreateDialog();
              }
            },
            needShadow: true,
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, {required VoidCallback onTap}) {
    return CircleAvatar(
      backgroundColor: Color.fromARGB(255, 125, 16, 8),
      radius: 15,
      child: InkWell(
        onTap: onTap,
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  // Column Deals() {
  //   return Column(
  //     children: [
  //       const Padding(
  //         padding: EdgeInsets.all(8.0),
  //         child: Text(
  //           'Select Deals',
  //           style: TextStyle(
  //             color: Colors.grey,
  //             fontWeight: FontWeight.bold,
  //             fontSize: 12,
  //           ),
  //         ),
  //       ),
  //       Padding(
  //         padding: const EdgeInsets.all(8.0),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             InkWell(
  //               onTap: () {
  //                 setState(() {
  //                   index2 = 0;
  //                 });
  //               },
  //               child: CustomTabContainer(
  //                 index: index2,
  //                 title: '2',
  //                 height: 40,
  //                 width: 50,
  //                 tabIndex: 0,
  //                 border: true,
  //                 radius: const BorderRadius.only(
  //                     topLeft: Radius.circular(10),
  //                     bottomLeft: Radius.circular(10)),
  //               ),
  //             ),
  //             InkWell(
  //               onTap: () {
  //                 setState(() {
  //                   index2 = 1;
  //                 });
  //               },
  //               child: CustomTabContainer(
  //                 index: index2,
  //                 title: '3',
  //                 tabIndex: 1,
  //                 height: 40,
  //                 width: 50,
  //                 border: true,
  //                 radius: const BorderRadius.only(
  //                     topRight: Radius.circular(10),
  //                     bottomRight: Radius.circular(10)),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       Padding(
  //         padding: const EdgeInsets.all(8.0),
  //         child: Text(
  //           'Entry Fee Rs. ${(value3 + 50).toInt()}',
  //         ),
  //       ),
  //       Center(
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             CircleAvatar(
  //               backgroundColor: Colors.grey,
  //               radius: 15,
  //               child: InkWell(
  //                 onTap: () {
  //                   setState(() {
  //                     value3--;
  //                   });
  //                 },
  //                 child: const Icon(Icons.remove),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 300,
  //               child: Slider(
  //                 min: 1,
  //                 max: 800,
  //                 onChanged: (value) {
  //                   setState(() {
  //                     value3 = value;
  //                   });
  //                 },
  //                 value: value3,
  //                 activeColor: Colors.green,
  //               ),
  //             ),
  //             CircleAvatar(
  //               backgroundColor: Colors.grey,
  //               radius: 15,
  //               child: InkWell(
  //                 onTap: () {
  //                   setState(() {
  //                     value1++;
  //                   });
  //                 },
  //                 child: const Icon(Icons.add),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       CustomButton(
  //         text: index4 == 0
  //             ? wallet["Wallets"]["totalRealBalance"] <= 0
  //             ? 'Add Cash'
  //             : "Play"
  //             : "Create Room",
  //         icon: index4 == 0
  //             ? wallet["Wallets"]["totalRealBalance"] <= 0
  //             ? 'assets/Asset 14.svg'
  //             : null
  //             : null,
  //         size: const Size(150, 50),
  //         textSize: 18,
  //         onPress: () {
  //           if (index4 == 0) {
  //             Get.to(() => const AddCash());
  //           } else {
  //             showGameCreateDialog();
  //           }
  //         },
  //         needShadow: true,
  //       ),
  //     ],
  //   );
  // }
  Container Pool() {
    List<num> prices = [];
    pool.forEach((key, value) {
      try {
        if (value != null && value["entryFee"] != null) {
          final entryFee = int.tryParse(value["entryFee"].toString());
          if (entryFee != null) {
            prices.add(entryFee);
          } else {
            log('Invalid entryFee for key $key: ${value["entryFee"]}');
          }
        } else {
          log('EntryFee is missing or null for key $key');
        }
      } catch (e) {
        log('Error processing key $key: $e');
      }
    });

    prices.sort((a, b) => a.compareTo(b));

    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            spreadRadius: 4,
            blurRadius: 10,
            offset: const Offset(4, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildCardSection(
                title: "Select Players",
                tabs: ["2", "6"],
                index: index2,
                onTabChange: (i) => setState(() {
                  index2 = i;
                }),
              ),
              _buildCardSection(
                title: "Select Pool Game",
                tabs: ["61", "101", "201"],
                index: index3,
                onTabChange: (i) => setState(() {
                  index3 = i;
                }),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Entry Fee Rs. ${(value2 + 80).toInt()}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCircleButton(Icons.remove, onTap: () {
                  if (value2 > 0) {
                    setState(() {
                      value2--;
                    });
                  }
                }),
                SizedBox(
                  width: 250,
                  child: Slider(
                    min: 0,
                    max: prices.length.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        value2 = value;
                      });
                    },
                    value: value2,
                    activeColor: Colors.green,
                  ),
                ),
                _buildCircleButton(Icons.add, onTap: () {
                  if (value2 < prices.length) {
                    setState(() {
                      value2++;
                    });
                  }
                }),
              ],
            ),
          ),
          CustomButton(
            text: index4 == 0
                ? wallet["Wallets"]["totalRealBalance"] <= 0
                    ? 'Add Cash'
                    : "Play"
                : "Create Room",
            icon: index4 == 0
                ? wallet["Wallets"]["totalRealBalance"] <= 0
                    ? 'assets/Asset 14.svg'
                    : null
                : null,
            size: const Size(150, 50),
            textSize: 18,
            onPress: () {
              if (index4 == 0) {
                Get.to(() => const AddCash());
              } else {
                showGameCreateDialog();
              }
            },
            needShadow: true,
          ),
        ],
      ),
    );
  }

  Widget _buildCardSection({
    required String title,
    required List<String> tabs,
    required int index,
    required Function(int) onTabChange,
  }) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 3,
            blurRadius: 8,
            offset: const Offset(3, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: tabs.asMap().entries.map((entry) {
              int i = entry.key;
              String tab = entry.value;
              return InkWell(
                onTap: () => onTabChange(i),
                child: CustomTabContainer(
                  index: index,
                  title: tab,
                  height: 40,
                  width: 50,
                  tabIndex: i,
                  border: true,
                  radius: i == 0
                      ? const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        )
                      : i == tabs.length - 1
                          ? const BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            )
                          : const BorderRadius.only(
                              // topRight: Radius.circular(10),
                              // bottomRight: Radius.circular(10),
                              ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // Column Pool() {
  //   // List<num> prices = [];
  //   // pool.forEach((key, value) {
  //   //   // prices.add(value["entryFee"]);
  //   //   prices.add(int.tryParse(value["entryFee"].toString()) ?? 0);
  //   // });
  //   List<num> prices = [];
  //   pool.forEach((key, value) {
  //     try {
  //       if (value != null && value["entryFee"] != null) {
  //         final entryFee = int.tryParse(value["entryFee"].toString());
  //         if (entryFee != null) {
  //           prices.add(entryFee);
  //         } else {
  //           log('Invalid entryFee for key $key: ${value["entryFee"]}');
  //         }
  //       } else {
  //         log('EntryFee is missing or null for key $key');
  //       }
  //     } catch (e) {
  //       log('Error processing key $key: $e');
  //     }
  //   });
  //
  //   prices.sort((a, b) => a.compareTo(b));
  //
  //
  //   prices.sort((a, b) => a.compareTo(b));
  //
  //   return Column(
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceAround,
  //         children: [
  //           Column(
  //             children: [
  //               const Padding(
  //                 padding: EdgeInsets.all(8.0),
  //                 child: Text(
  //                   'Select Players',
  //                   style: TextStyle(
  //                     color: Colors.grey,
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 12,
  //                   ),
  //                 ),
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           index2 = 0;
  //                         });
  //                       },
  //                       child: CustomTabContainer(
  //                         index: index2,
  //                         title: '2',
  //                         height: 40,
  //                         width: 50,
  //                         tabIndex: 0,
  //                         border: true,
  //                         radius: const BorderRadius.only(
  //                             topLeft: Radius.circular(10),
  //                             bottomLeft: Radius.circular(10)),
  //                       ),
  //                     ),
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           index2 = 1;
  //                         });
  //                       },
  //                       child: CustomTabContainer(
  //                         index: index2,
  //                         title: '6',
  //                         height: 40,
  //                         width: 50,
  //                         tabIndex: 1,
  //                         border: true,
  //                         radius: const BorderRadius.only(
  //                             topRight: Radius.circular(10),
  //                             bottomRight: Radius.circular(10)),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //           Column(
  //             children: [
  //               const Padding(
  //                 padding: EdgeInsets.all(8.0),
  //                 child: Text(
  //                   'Select Pool Game',
  //                   style: TextStyle(
  //                     color: Colors.grey,
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 12,
  //                   ),
  //                 ),
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           index3 = 0;
  //                         });
  //                       },
  //                       child: CustomTabContainer(
  //                         index: index3,
  //                         title: '61',
  //                         height: 40,
  //                         width: 50,
  //                         tabIndex: 0,
  //                         border: true,
  //                         radius: const BorderRadius.only(
  //                             topLeft: Radius.circular(10),
  //                             bottomLeft: Radius.circular(10)),
  //                       ),
  //                     ),
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           index3 = 1;
  //                         });
  //                       },
  //                       child: CustomTabContainer(
  //                         index: index3,
  //                         title: '101',
  //                         height: 40,
  //                         width: 50,
  //                         tabIndex: 1,
  //                         border: true,
  //                         radius: const BorderRadius.only(
  //                             topRight: Radius.circular(0),
  //                             bottomRight: Radius.circular(0)),
  //                       ),
  //                     ),
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           index3 = 2;
  //                         });
  //                       },
  //                       child: CustomTabContainer(
  //                         index: index3,
  //                         title: '201',
  //                         height: 40,
  //                         width: 50,
  //                         tabIndex: 2,
  //                         border: true,
  //                         radius: const BorderRadius.only(
  //                             topRight: Radius.circular(10),
  //                             bottomRight: Radius.circular(10)),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //       Padding(
  //         padding: const EdgeInsets.all(8.0),
  //         child: Text(
  //           'Entry Fee Rs. ${(value2 + 80).toInt()}',
  //         ),
  //       ),
  //       Center(
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             CircleAvatar(
  //               backgroundColor: Colors.grey,
  //               radius: 15,
  //               child: InkWell(
  //                 onTap: () {
  //                   if (value2 > 0) {
  //                     setState(() {
  //                       value2--;
  //                     });
  //                   }
  //                 },
  //                 child: const Icon(Icons.remove),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 300,
  //               child: Slider(
  //                 min: 0,
  //                 max: prices.length.toDouble(),
  //                 onChanged: (value) {
  //                   setState(() {
  //                     value2 = value;
  //                   });
  //                 },
  //                 value: value2,
  //                 activeColor: Colors.green,
  //               ),
  //             ),
  //             CircleAvatar(
  //               backgroundColor: Colors.grey,
  //               radius: 15,
  //               child: InkWell(
  //                 onTap: () {
  //                   if (value2 < prices.length) {
  //                     setState(() {
  //                       value2++;
  //                     });
  //                   }
  //                 },
  //                 child: const Icon(Icons.add),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       CustomButton(
  //         text: index4 == 0
  //             ? wallet["Wallets"]["totalRealBalance"] <= 0
  //             ? 'Add Cash'
  //             : "Play"
  //             : "Create Room",
  //         icon: index4 == 0
  //             ? wallet["Wallets"]["totalRealBalance"] <= 0
  //             ? 'assets/Asset 14.svg'
  //             : null
  //             : null,
  //         size: const Size(150, 50),
  //         textSize: 18,
  //         onPress: () {
  //           if (index4 == 0) {
  //             Get.to(() => const AddCash());
  //           } else {
  //             showGameCreateDialog();
  //           }
  //         },
  //         needShadow: true,
  //       ),
  //     ],
  //   );
  // }

  Future<Object?> showGameCreateDialog() {
    return showGeneralDialog(
      context: context,
      pageBuilder: (context, _, __) {
        Get.put(GamesRepo())
          ..obs
          ..createGame(
            gameType: "Practice",
            gameSubtype: "Points",
            seats: index2 == 0 ? 2 : 6,
            prize: 200,
            deals: 0,
            entryFee: 100,
          );
        final String? gameId = createGameResponse.value.games?.sId;
        return Center(
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              height: 250,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Spacer(),
                        Image.asset(
                          'assets/logo without background.png',
                          height: 40,
                          width: 40,
                        ),
                        const Spacer(),
                        Text(
                          "Create Room",
                          style: textStyle1,
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "Share the below game ID with your friends to start playing with them.",
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    DottedBorder(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () {
                            Share.share(
                                "Hi friends please join the game with the following code ${gameId ?? (maths.Random.secure().nextDouble() * 827387483).toInt().toRadixString(5)}");
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(gameId ??
                                  (maths.Random.secure().nextDouble() *
                                          827387483)
                                      .toInt()
                                      .toRadixString(5)),
                              const SizedBox(width: 50),
                              const Icon(Icons.share),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Column Points() {
    return Column(
      children: [
        _buildShadowedCard(
          child: Container(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Select Players',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            index2 = 0;
                          });
                        },
                        child: CustomTabContainer(
                          index: index2,
                          title: '2',
                          height: 40,
                          width: 50,
                          tabIndex: 0,
                          border: true,
                          radius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomLeft: Radius.circular(10)),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index2 = 1;
                          });
                        },
                        child: CustomTabContainer(
                          index: index2,
                          title: '6',
                          height: 40,
                          width: 50,
                          tabIndex: 1,
                          border: true,
                          radius: const BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildShadowedCard(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Point value Rs. ${value1 ~/ 10} > Entry Fee Rs. ${(value1 + 80).toInt()}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircularButton(Icons.remove, onTap: () {
                setState(() {
                  if (value1 > 50) {
                    value1--;
                  }
                });
              }, color: Colors.white),
              SizedBox(
                width: 300,
                child: Slider(
                  min: 50,
                  max: 800,
                  onChanged: (value) {
                    setState(() {
                      value1 = value;
                    });
                  },
                  value: value1,
                  activeColor: Colors.green,
                ),
              ),
              _buildCircularButton(Icons.add, onTap: () {
                setState(() {
                  value1++;
                });
              }, color: Colors.white),
            ],
          ),
        ),
        CustomButton(
          text: index4 == 0
              ? wallet["Wallets"]["totalRealBalance"] <= 0
                  ? 'Add Cash'
                  : "Play"
              : "Create Room",
          icon: index4 == 0
              ? wallet["Wallets"]["totalRealBalance"] <= 0
                  ? 'assets/Asset 14.svg'
                  : null
              : null,
          size: const Size(150, 50),
          textSize: 18,
          onPress: () {
            if (index4 == 0) {
              Get.to(() => const AddCash());
            } else {
              showGameCreateDialog();
            }
          },
          needShadow: true,
        ),
      ],
    );
  }

  Widget _buildShadowedCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            offset: const Offset(4, 4),
            blurRadius: 10,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.grey.shade400,
            offset: const Offset(-4, -4),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildCircularButton(IconData icon,
      {required VoidCallback onTap, required Color color}) {
    return CircleAvatar(
      // backgroundColor: Colors.black12,
      backgroundColor: Color.fromARGB(255, 125, 16, 8),
      radius: 15,
      child: InkWell(
        onTap: onTap,
        child: Icon(
          icon,
          color: color,
        ),
      ),
    );
  }
}
