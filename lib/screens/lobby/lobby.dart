import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/repository/banner.dart';
import 'package:rummy/repository/games.dart';
import 'package:rummy/repository/notification.dart';
import 'package:rummy/repository/wallet.dart';
import 'package:rummy/screens/lobby/practice.dart';
import 'package:rummy/screens/lobby/tournament/tournament.dart';

import '../../custom/custom_tab_container.dart';
import 'cash.dart';

class Lobby extends StatefulWidget {
  final int? index;
  const Lobby({Key? key, required this.index}) : super(key: key);

  @override
  State<Lobby> createState() => _LobbyState();
}

class _LobbyState extends State<Lobby> {
  int index = 0;
  int index2 = 0;
  int index3 = 0;
  int? index4 = 1;
  List prices = [10000, 5000, 3500, 1000, 500, 100];
  List entry = [2000, 1000, 500, 100, 50, 10];
  var games = Get.put(GamesRepo());

  @override
  void initState() {
    if (widget.index != null) {
      index4 = widget.index;
    }
    // Banners.getBannerByName(index: 2);
    Banners.getAllBanners();
    Notifications().getAllNotification();
    Auth.getPlayerDetails();
    Wallet.getWalletDetails();
    games
      ..getGameByType(type: 'cash')
      ..getGameByType(type: 'practise')
      ..getGameByType(type: 'tournament')
      ..getGameBySubtype(type: 'points')
      ..getGameBySubtype(type: 'pool')
      ..getGameBySubtype(type: 'deals');
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: Colors.yellow[50],
        // color: const Color.fromARGB(255, 55, 6, 9),
        color:  Colors.grey[300],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 120,
              width: MediaQuery.of(context).size.width,
              child: Image.network(
                'https://th.bing.com/th/id/OIP.8aPL6x5npggHsG3KajnkPwHaEK?pid=ImgDet&rs=1',
                fit: BoxFit.fill,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5, top: 5, bottom: 5,right: 5),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        index4 = 0;
                      });
                    },
                    child: CustomTabContainer(
                      index: index4!,
                      tabIndex: 0,
                      title: 'CASH',
                      border: true,
                      height: 40,
                      icon: 'assets/Asset 15.svg',
                      width: MediaQuery.of(context).size.width / 3.7,
                      color:  Colors.orange,
                      unselectedColor:  Colors.grey[600],
                      textColor: Colors.white,
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                        bottomLeft: Radius.circular(7),
                        bottomRight: Radius.circular(7),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5, top: 5, bottom: 5,right: 5),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        index4 = 1;
                      });
                    },
                    child: CustomTabContainer(
                      index: index4!,
                      tabIndex: 1,
                      title: 'PRACTICE',
                      border: true,
                      height: 40,
                      icon: 'assets/cup rounded.svg',
                      width: MediaQuery.of(context).size.width / 3.4,
                      unselectedColor:  Colors.grey[600],
                      color:  Colors.orange,
                      textColor: Colors.white,
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                        bottomLeft: Radius.circular(7),
                        bottomRight: Radius.circular(7),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5, top: 5, bottom: 5,right: 5),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        index4 = 2;
                      });
                    },
                    child: CustomTabContainer(
                      index: index4!,
                      tabIndex: 2,
                      title: 'TOURNAMENT',
                      border: true,
                      height: 40,
                      icon: 'assets/cup rounded.svg',
                      width: MediaQuery.of(context).size.width / 2.8,
                      unselectedColor:  Colors.grey[600],
                      color:  Colors.orange,
                      textColor: Colors.white,
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                        bottomLeft: Radius.circular(7),
                        bottomRight: Radius.circular(7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            index4 == 0 ? cashColumn() : Container(),
            index4 == 1 ? practiceColumn() : Container(),
            index4 == 2 ? tournamentColumn() : Container(),
          ],
        ),
      ),
    );
  }

  Widget tournamentColumn() {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: const Tournament(),
      ),
    );
  }

  Widget practiceColumn() {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: const Practice(),
      ),
    );
  }

  Widget cashColumn() {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: const Cash(),
      ),
    );
  }
}
