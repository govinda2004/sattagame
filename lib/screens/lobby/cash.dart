// ignore_for_file: non_constant_identifier_names

import 'dart:math' as maths;

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/repository/games.dart';
import 'package:share_plus/share_plus.dart';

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
  double value1 = 50, value2 = 0, value3 = 100;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
          const SizedBox(height: 20),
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
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 15),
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
    );
  }

  Column Deals() {
    return Column(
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
                  title: '3',
                  tabIndex: 1,
                  height: 40,
                  width: 50,
                  border: true,
                  radius: const BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Entry Fee Rs. ${(value3 + 50).toInt()}',
          ),
        ),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      value3--;
                    });
                  },
                  child: const Icon(Icons.remove),
                ),
              ),
              SizedBox(
                width: 300,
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
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      value1++;
                    });
                  },
                  child: const Icon(Icons.add),
                ),
              ),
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

  Column Pool() {
    List<num> prices = [];
    pool.forEach((key, value) {
      prices.add(value["entryFee"]);
    });

    prices.sort((a, b) => a.compareTo(b));

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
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
            Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Select Pool Game',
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
                            index3 = 0;
                          });
                        },
                        child: CustomTabContainer(
                          index: index3,
                          title: '61',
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
                            index3 = 1;
                          });
                        },
                        child: CustomTabContainer(
                          index: index3,
                          title: '101',
                          height: 40,
                          width: 50,
                          tabIndex: 1,
                          border: true,
                          radius: const BorderRadius.only(
                              topRight: Radius.circular(0),
                              bottomRight: Radius.circular(0)),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index3 = 2;
                          });
                        },
                        child: CustomTabContainer(
                          index: index3,
                          title: '201',
                          height: 40,
                          width: 50,
                          tabIndex: 2,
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
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Entry Fee Rs. ${(value2 + 80).toInt()}',
          ),
        ),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    if (value2 > 0) {
                      setState(() {
                        value2--;
                      });
                    }
                  },
                  child: const Icon(Icons.remove),
                ),
              ),
              SizedBox(
                width: 300,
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
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    if (value2 < prices.length) {
                      setState(() {
                        value2++;
                      });
                    }
                  },
                  child: const Icon(Icons.add),
                ),
              ),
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
            child: Container(
              height: 200,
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
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Point value Rs. ${value1 ~/ 10} > Entry Fee Rs. ${(value1 + 80).toInt()}',
          ),
        ),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black12,
                foregroundColor: Colors.white,
                radius: 15,
                child: Center(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (value1 > 50) {
                          value1--;
                        }
                      });
                    },
                    child: const Icon(
                      Icons.remove,
                      color: Colors.red,
                    ),
                  ),
                ),
              ),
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
              CircleAvatar(
                backgroundColor: Colors.black12,
                foregroundColor: Colors.white,
                radius: 15,
                child: Center(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        value1++;
                      });
                    },
                    child: const Icon(
                      Icons.add,
                      color: Colors.green,
                    ),
                  ),
                ),
              ),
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
}
