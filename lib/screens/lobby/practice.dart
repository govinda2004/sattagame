import 'dart:developer';
import 'dart:io';

import 'package:device_apps/device_apps.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_dialog.dart';
import 'package:rummy/repository/games.dart';
import 'package:rummy/screens/lobby/game_download.dart';
import 'package:rummy/styles/styles.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:socket_io_client/socket_io_client.dart';

import '../../custom/custom_elevated_button.dart';
import '../../custom/custom_tab_container.dart';
import '../../repository/authentication.dart';

Future apkInstalledWithVersion(
  String version,
  String packageName,
  String intentName,
  String gameType,
  BuildContext context, {
  int? players,
}) async {
  try {
    bool installed = await DeviceApps.isAppInstalled('com.newton.rummy');
    if (installed) {
      Application? app = await DeviceApps.getApp('com.newton.rummy');
      app!.openApp();
      log(app.category.toString());
      log(app.packageName.toString());
      log(app.enabled.toString());
      log(app.appName.toString());
      if (Platform.isAndroid) {
        const platform = MethodChannel('com.game.main');
        var param = {
          'intent_name': 'com.unique.as.newtonrummy',
          "player_id": data["playerId"],
          "user_name": "ashgvcsa",
          "game_charge": "12000",
          "game_fee": "3",
          "game_type": gameType,
          "no_of_players": (players ?? 3).toString(),
          "game_id": "712ghedns",
          "tour_id": "ashjcasc",
        };
        platform.invokeMethod('run_apk', param);
        return true;
      } else {
        return false;
      }
    } else {
      Get.to(
        () => GameDownloadScreen(
          packageName: 'com.game.main',
          url:
              'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
          version: version,
          image: Container(),
          intent: 'com.unique.as.newtonrummy',
        ),
      );
    }
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return false;
  }
}

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  var index = 0;
  var index2 = 0;
  var index3 = 0;

  var gamesRepo = Get.put(GamesRepo());
  // IO.Socket socket = IO.io('http://api.newtonrummy.com');

  Socket socket = io(
      'https://server.newtonrummy.com',
      OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect() // disable auto-connection
          .setExtraHeaders({'foo': 'bar'})
          .build());

  @override
  void initState() {
    super.initState();
    try {
      HttpOverrides.global = MyHttpOverrides();
      socket
        ..connect()
        ..onConnect((_) {
          debugPrint('connected' * 10);
        })
        ..onAny((event, data) {
          debugPrint(data.toString());
          debugPrint(event.toString());
        })
        ..emit("startGame", {
          "playerId": data.value["playerId"],
        });
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Colors.grey[200],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              color: Colors.grey[300],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 4, top: 4),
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
                        width: MediaQuery.of(context).size.width / 3.5,
                        color: Colors.white,
                        textColor: const Color.fromARGB(255, 125, 16, 8),
                        radius: const BorderRadius.only(
                          topLeft: Radius.circular(3),
                          topRight: Radius.circular(3),
                          bottomRight: Radius.circular(3),
                          bottomLeft: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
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
                          bottomRight: Radius.circular(3),
                          bottomLeft: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 4, top: 4),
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
                          bottomRight: Radius.circular(3),
                          bottomLeft: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: [
                index == 0 ? buildCardSection() : Container(),
              ],
            ),

            //     ? Column(
            //   children: [
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.end,
            //       children: [
            //         Padding(
            //           padding: const EdgeInsets.all(8.0),
            //           child: FloatingActionButton(
            //             backgroundColor: Colors.white,
            //             onPressed: () {
            //               CustomDialog.showDialog(
            //                 [
            //                   Padding(
            //                     padding: const EdgeInsets.all(8.0),
            //                     child: Text(
            //                       'some text ' * 100,
            //                       style: small.copyWith(
            //                         color: Colors.black,
            //                       ),
            //                     ),
            //                   ),
            //                   CustomButton(
            //                     text: 'Ok',
            //                     onPress: () {
            //                       Get.back();
            //                     },
            //                     size: const Size(100, 30),
            //                     needShadow: false,
            //                   ),
            //                 ],
            //                 'Information',
            //               );
            //             },
            //             mini: true,
            //             child: const Icon(
            //               Icons.question_mark,
            //               color: Colors.black,
            //             ),
            //           ),
            //         )
            //       ],
            //     ),
            //     const Padding(
            //       padding: EdgeInsets.all(8.0),
            //       child: Text(
            //         'Select Players',
            //         style: TextStyle(
            //           color: Colors.grey,
            //           fontWeight: FontWeight.bold,
            //           fontSize: 12,
            //         ),
            //       ),
            //     ),
            //     Padding(
            //       padding: const EdgeInsets.all(8.0),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           InkWell(
            //             onTap: () {
            //               setState(() {
            //                 index2 = 0;
            //               });
            //             },
            //             child: CustomTabContainer(
            //               index: index2,
            //               height: 40,
            //               width: 50,
            //               title: '2',
            //               tabIndex: 0,
            //               border: true,
            //               radius: const BorderRadius.only(
            //                   topLeft: Radius.circular(10),
            //                   bottomLeft: Radius.circular(10)),
            //             ),
            //           ),
            //           InkWell(
            //             onTap: () {
            //               setState(() {
            //                 index2 = 1;
            //               });
            //             },
            //             child: CustomTabContainer(
            //               index: index2,
            //               title: '6',
            //               height: 40,
            //               width: 50,
            //               tabIndex: 1,
            //               border: true,
            //               radius: const BorderRadius.only(
            //                   topRight: Radius.circular(10),
            //                   bottomRight: Radius.circular(10)),
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //     CustomButton(
            //       text: 'PLAY NOW',
            //       size: const Size(130, 50),
            //       textSize: 18,
            //       onPress: () {
            //         // socket.emit(
            //         //   "startGame",
            //         //   {
            //         //     "playerId": data["playerId"],
            //         //   },
            //         // );
            //         gamesRepo.createGame(
            //           seats: index2 == 0 ? 2 : 6,
            //           deals: 0,
            //           entryFee: 200,
            //           gameSubtype: index == 0
            //               ? "Points"
            //               : index == 1
            //               ? "Pool"
            //               : "Deals",
            //           gameType: 'Practice',
            //           prize: 0,
            //         );
            //         apkInstalledWithVersion(
            //           '',
            //           '',
            //           'action_view',
            //           "pointsrummy",
            //           context,
            //           players: index2 == 0 ? 2 : 6,
            //         );
            //       },
            //       needShadow: true,
            //     ),
            //   ],
            // )

            index == 1
                ? Column(
                    children: [
                      // Floating Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: FloatingActionButton(
                              backgroundColor: Colors.white,
                              onPressed: () {
                                CustomDialog.showDialog(
                                  [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        'some text ' * 100,
                                        style: small.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    CustomButton(
                                      text: 'Ok',
                                      onPress: () {
                                        Get.back();
                                      },
                                      size: const Size(100, 30),
                                      needShadow: false,
                                    ),
                                  ],
                                  'Information',
                                );
                              },
                              mini: true,
                              child: const Icon(
                                Icons.question_mark,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Card Container with Shadow and 3D Effect
                      Container(
                        margin: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 3,
                              blurRadius: 10,
                              offset: Offset(0, 3), // Shadow position
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              // Select Players Section
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                                    topLeft:
                                                        Radius.circular(10),
                                                    bottomLeft:
                                                        Radius.circular(10)),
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
                                                    topRight:
                                                        Radius.circular(10),
                                                    bottomRight:
                                                        Radius.circular(10)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Select Pool Game Section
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                                    topLeft:
                                                        Radius.circular(10),
                                                    bottomLeft:
                                                        Radius.circular(10)),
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
                                                    topRight:
                                                        Radius.circular(0),
                                                    bottomRight:
                                                        Radius.circular(0)),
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
                                                    topRight:
                                                        Radius.circular(10),
                                                    bottomRight:
                                                        Radius.circular(10)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              // PLAY NOW Button
                              CustomButton(
                                text: 'PLAY NOW',
                                size: const Size(130, 50),
                                textSize: 18,
                                onPress: () {
                                  socket.emit(
                                    "startGame",
                                    {
                                      "playerId": data["playerId"],
                                    },
                                  );
                                },
                                needShadow: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )

                // ? Column(
                //     children: [
                //       Row(
                //         mainAxisAlignment: MainAxisAlignment.end,
                //         children: [
                //           Padding(
                //             padding: const EdgeInsets.all(8.0),
                //             child: FloatingActionButton(
                //               backgroundColor: Colors.white,
                //               onPressed: () {
                //                 CustomDialog.showDialog(
                //                   [
                //                     Padding(
                //                       padding: const EdgeInsets.all(8.0),
                //                       child: Text(
                //                         'some text ' * 100,
                //                         style: small.copyWith(
                //                           color: Colors.black,
                //                         ),
                //                       ),
                //                     ),
                //                     CustomButton(
                //                       text: 'Ok',
                //                       onPress: () {
                //                         Get.back();
                //                       },
                //                       size: const Size(100, 30),
                //                       needShadow: false,
                //                     ),
                //                   ],
                //                   'Information',
                //                 );
                //               },
                //               mini: true,
                //               child: const Icon(
                //                 Icons.question_mark,
                //                 color: Colors.black,
                //               ),
                //             ),
                //           )
                //         ],
                //       ),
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
                //       CustomButton(
                //         text: 'PLAY NOW',
                //         size: const Size(130, 50),
                //         textSize: 18,
                //         onPress: () {
                //           socket.emit(
                //             "startGame",
                //             {
                //               "playerId": data["playerId"],
                //             },
                //           );
                //           // gamesRepo.createGame(
                //           //   seats: index2 == 0 ? 2 : 6,
                //           //   deals: 0,
                //           //   entryFee: 200,
                //           //   gameSubtype: index == 0
                //           //       ? "Points"
                //           //       : index == 1
                //           //           ? "Pool"
                //           //           : "Deals",
                //           //   gameType: 'Practice',
                //           //   prize: 0,
                //           // );
                //           // apkInstalledWithVersion(
                //           //   '',
                //           //   '',
                //           //   'action_view',
                //           //   "poolrummy",
                //           //   context,
                //           //   players: index2 == 0 ? 2 : 6,
                //           // );
                //         },
                //         needShadow: true,
                //       ),
                //     ],
                //   )
                : Container(),
            index == 2 ?
            Column(
              children: [
                // Floating Action Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: FloatingActionButton(
                        backgroundColor: Colors.white,
                        onPressed: () {
                          CustomDialog.showDialog(
                            [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'some text ' * 100,
                                  style: small.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              CustomButton(
                                text: 'Ok',
                                onPress: () {
                                  Get.back();
                                },
                                size: const Size(100, 30),
                                needShadow: false,
                              ),
                            ],
                            'Information',
                          );
                        },
                        mini: true,
                        child: const Icon(
                          Icons.question_mark,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                // Card Container with Shadow and 3D Effect
                Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3), // Shadow position
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // Select Deals Title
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

                        // Select Deals Tab Section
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
                                  tabIndex: 0,
                                  height: 40,
                                  width: 50,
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

                        // PLAY NOW Button
                        CustomButton(
                          text: 'PLAY NOW',
                          size: const Size(130, 50),
                          textSize: 18,
                          onPress: () {
                            socket.emit(
                              "startGame",
                              {
                                "playerId": data["playerId"],
                              },
                            );
                            // Add game-related logic here
                          },
                          needShadow: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )

            // ? Column(
                //     children: [
                //       Row(
                //         mainAxisAlignment: MainAxisAlignment.end,
                //         children: [
                //           Padding(
                //             padding: const EdgeInsets.all(8.0),
                //             child: FloatingActionButton(
                //               backgroundColor: Colors.white,
                //               onPressed: () {
                //                 CustomDialog.showDialog(
                //                   [
                //                     Padding(
                //                       padding: const EdgeInsets.all(8.0),
                //                       child: Text(
                //                         'some text ' * 100,
                //                         style: small.copyWith(
                //                           color: Colors.black,
                //                         ),
                //                       ),
                //                     ),
                //                     CustomButton(
                //                       text: 'Ok',
                //                       onPress: () {
                //                         Get.back();
                //                       },
                //                       size: const Size(100, 30),
                //                       needShadow: false,
                //                     ),
                //                   ],
                //                   'Information',
                //                 );
                //               },
                //               mini: true,
                //               child: const Icon(
                //                 Icons.question_mark,
                //                 color: Colors.black,
                //               ),
                //             ),
                //           )
                //         ],
                //       ),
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
                //                 tabIndex: 0,
                //                 height: 40,
                //                 width: 50,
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
                //                 height: 40,
                //                 width: 50,
                //                 tabIndex: 1,
                //                 border: true,
                //                 radius: const BorderRadius.only(
                //                     topRight: Radius.circular(10),
                //                     bottomRight: Radius.circular(10)),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //       CustomButton(
                //         text: 'PLAY NOW',
                //         size: const Size(130, 50),
                //         textSize: 18,
                //         onPress: () {
                //           socket.emit(
                //             "startGame",
                //             {
                //               "playerId": data["playerId"],
                //             },
                //           );
                //           // gamesRepo.createGame(
                //           //   seats: index2 == 0 ? 2 : 6,
                //           //   deals: 0,
                //           //   entryFee: 200,
                //           //   gameSubtype: index == 0
                //           //       ? "Points"
                //           //       : index == 1
                //           //           ? "Pool"
                //           //           : "Deals",
                //           //   gameType: 'Practise',
                //           //   prize: 0,
                //           // );
                //           // apkInstalledWithVersion(
                //           //   '',
                //           //   '',
                //           //   'action_view',
                //           //   "dealrummy",
                //           //   context,
                //           //   players: index2 == 0 ? 2 : 6,
                //           // );
                //         },
                //         needShadow: true,
                //       ),
                //     ],
                //   )
                : Container(),
          ],
        ),
      ),
    );
  }

  Container buildCardSection() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(4, 6), // Creates a 3D shadow effect
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: FloatingActionButton(
                  backgroundColor: Colors.white,
                  onPressed: () {
                    CustomDialog.showDialog(
                      [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Some text ' * 100,
                            style: small.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ),
                        CustomButton(
                          text: 'Ok',
                          onPress: () {
                            Get.back();
                          },
                          size: const Size(100, 30),
                          needShadow: false,
                        ),
                      ],
                      'Information',
                    );
                  },
                  mini: true,
                  child: const Icon(
                    Icons.question_mark,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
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
                    height: 40,
                    width: 50,
                    title: '2',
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
                    title: '6',
                    height: 40,
                    width: 50,
                    tabIndex: 1,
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
          CustomButton(
            text: 'PLAY NOW',
            size: const Size(130, 50),
            textSize: 18,
            onPress: () {
              gamesRepo.createGame(
                seats: index2 == 0 ? 2 : 6,
                deals: 0,
                entryFee: 200,
                gameSubtype: index == 0
                    ? "Points"
                    : index == 1
                        ? "Pool"
                        : "Deals",
                gameType: 'Practice',
                prize: 0,
              );
              apkInstalledWithVersion(
                '',
                '',
                'action_view',
                "pointsrummy",
                context,
                players: index2 == 0 ? 2 : 6,
              );
            },
            needShadow: true,
          ),
        ],
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
