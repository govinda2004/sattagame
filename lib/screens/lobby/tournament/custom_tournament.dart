import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../custom/custom_elevated_button.dart';
import '../../../models.dart/tournaments.dart/tournaments_all.dart';
import '../practice.dart';
import 'details.dart';

class CustomTournamentWidget extends StatelessWidget {
  final Tournaments data;
  const CustomTournamentWidget({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    debugPrint(data.toString());
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: const Color.fromARGB(255, 125, 16, 8),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(
                      'assets/thunderbolt.svg',
                      color: Colors.white,
                      height: 20,
                    ),
                  ),
                  Text(
                    data.tournamentTitle ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Get.to(() => Details(
                            completed: true,
                            id: data.sId!,
                          ));
                    },
                    child: const Text(
                      'Details >>',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset(
                            'assets/award.svg',
                            color: Colors.yellow,
                            height: 30,
                          ),
                        ),
                        Text(
                          data.bonusAmount ?? "",
                          style: const TextStyle(
                            // color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Earn Countdown Series Leaderboard Points',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.red.shade900,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  children: [
                    Text(
                      'Entry: Rs. ${data.entryFee ?? "10"}',
                      style: const TextStyle(
                        // color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CustomButton(
                      text: 'Join',
                      onPress: () {
                        apkInstalledWithVersion(
                          '',
                          '',
                          'action_view',
                          "pointsrummy",
                          context,
                          players: data.maxPlayers,
                        );
                      },
                      size: const Size(100, 30),
                      needShadow: false,
                      textSize: 10,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 5),
            Container(
              color: Colors.green,
              height: 4,
              width: 30,
            ),
            Container(
              height: 30,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Winners\n8',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                    ),
                  ),
                  const VerticalDivider(),
                  Text(
                    'Seats\n10/${data.maxPlayers}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                    ),
                  ),
                  const VerticalDivider(),
                  const Text(
                    'Prizes\nRs',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                    ),
                  ),
                  const VerticalDivider(),
                  // Text(
                  //   'Tournament starts at\n${data.tournamentStart!.date}',
                  //   textAlign: TextAlign.center,
                  //   style: const TextStyle(
                  //     fontSize: 10,
                  //   ),
                  // ),
                  Text(
                    data.tournamentStart != null
                        ? 'Tournament starts at\n${data.tournamentStart!.date}'
                        : 'Tournament start at\n 01-08-24',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
