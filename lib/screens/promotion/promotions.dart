import 'package:flutter/material.dart';
import 'package:rummy/custom/carousel_slider.dart';
import 'package:rummy/custom/custom_tab_container.dart';

import 'bonus.dart';
import 'leaderboard.dart';
import 'tournament/tournament.dart';

class Promotions extends StatefulWidget {
  const Promotions({super.key});

  @override
  State<Promotions> createState() => _PromotionsState();
}

class _PromotionsState extends State<Promotions> {
  int index = 0;
  int index1 = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Carousel(
            height: 300,
            position: "Promotion-Page",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      index = 0;
                    });
                  },
                  child: CustomTabContainer(
                    index: index,
                    title: 'BONUS',
                    tabIndex: 0,
                    border: true,
                    height: 33,
                    width: MediaQuery.of(context).size.width / 3.4,
                    textColor: Colors.white,
                    color: const Color.fromARGB(255, 198, 47, 0),
                    radius: const BorderRadius.only(
                      topLeft: Radius.circular(7),
                      topRight: Radius.circular(7),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      index = 1;
                    });
                  },
                  child: CustomTabContainer(
                    index: index,
                    title: 'TOURNAMENT',
                    tabIndex: 1,
                    border: true,
                    height: 33,
                    width: MediaQuery.of(context).size.width / 3.4,
                    textColor: Colors.white,
                    color: const Color.fromARGB(255, 198, 47, 0),
                    radius: const BorderRadius.only(
                      topLeft: Radius.circular(7),
                      topRight: Radius.circular(7),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      index = 2;
                    });
                  },
                  child: CustomTabContainer(
                    index: index,
                    title: 'LEADERBOARD',
                    tabIndex: 2,
                    border: true,
                    height: 33,
                    width: MediaQuery.of(context).size.width / 3.4,
                    textColor: Colors.white,
                    color: const Color.fromARGB(255, 198, 47, 0),
                    radius: const BorderRadius.only(
                      topLeft: Radius.circular(7),
                      topRight: Radius.circular(7),
                    ),
                  ),
                ),
              ],
            ),
          ),
          index == 0 ? const Bonus() : Container(),
          index == 1 ? const Tournament() : Container(),
          index == 2 ? const Leaderboard() : Container(),
        ],
      ),
    );
  }
}
