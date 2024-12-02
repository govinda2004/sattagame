// ignore_for_file: import_of_legacy_library_into_null_safe

import 'package:flutter/material.dart';

import '../../custom/custom_tab_container.dart';
import 'daily.dart';
import 'hourly.dart';
import 'monthly.dart';
import 'weekly.dart';

class Leaderboard extends StatefulWidget {
  const Leaderboard({super.key});

  @override
  State<Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  var index1 = 0;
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
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                right: 16,
                left: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        index1 = 0;
                      });
                    },
                    child: CustomTabContainer(
                      index: index1,
                      title: 'HOURLY',
                      tabIndex: 0,
                      border: true,
                      height: 40,
                      width: 75,
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 198, 47, 0),
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        index1 = 1;
                      });
                    },
                    child: CustomTabContainer(
                      index: index1,
                      title: 'DAILY',
                      tabIndex: 1,
                      border: true,
                      height: 40,
                      width: 75,
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 198, 47, 0),
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        index1 = 2;
                      });
                    },
                    child: CustomTabContainer(
                      index: index1,
                      title: 'WEEKLY',
                      tabIndex: 2,
                      border: true,
                      height: 40,
                      width: 75,
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 198, 47, 0),
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        index1 = 3;
                      });
                    },
                    child: CustomTabContainer(
                      index: index1,
                      title: 'MONTHLY',
                      tabIndex: 3,
                      border: true,
                      height: 40,
                      width: 75,
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 198, 47, 0),
                      radius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            index1 == 0 ? const Hourly() : Container(),
            index1 == 1 ? const Daily() : Container(),
            index1 == 2 ? const Weekly() : Container(),
            index1 == 3 ? const Monthly() : Container(),
          ],
        ),
      ),
    );
  }
}
