import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/screens/navigation.dart';
import 'package:rummy/screens/promotion/tournament/cash_tournament.dart';
import 'package:rummy/screens/promotion/tournament/custom_tournament.dart';
import 'package:rummy/screens/promotion/tournament/free_tournament.dart';

class Tournament extends StatelessWidget {
  const Tournament({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 270,
                child: GridView(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.25,
                  ),
                  physics: const ClampingScrollPhysics(),
                  children: [
                    CustomTournament(
                      title1: 'FREE',
                      color: Colors.blueGrey.shade900,
                      onTap: () {
                        Get.offAll(
                          () => const Navigation(
                            index: 2,
                            index2: 3,
                          ),
                        );
                      },
                      knowMore: () {
                        Get.to(() => FreeTournament());
                      },
                      subtitle: 'Join For free',
                      title2: 'TOURNAMENTS',
                    ),
                    CustomTournament(
                      title1: 'CASH',
                      color: Colors.red.shade900,
                      onTap: () {},
                      knowMore: () {
                        Get.to(() => CashTournament());
                      },
                      subtitle: 'Join with entry fee',
                      title2: 'TOURNAMENTS',
                    ),
                    // CustomTournament(
                    //   title1: 'LOYALTY',
                    //   color: Colors.purple.shade900,
                    //   onTap: () {},
                    //   knowMore: () {
                    //     Get.to(() => LoyaltyTournament());
                    //   },
                    //   subtitle: 'Join with Loyalty Points',
                    //   title2: 'TOURNAMENTS',
                    // ),
                    CustomTournament(
                      title1: 'SPECIAL',
                      color: Colors.pink.shade900,
                      onTap: () {},
                      knowMore: () {},
                      subtitle: 'Win from Rs. 3.5 Crore in Countdown Series',
                      title2: 'TOURNAMENTS',
                    ),
                  ],
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Card(
            //     elevation: 0,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(4),
            //     ),
            //     clipBehavior: Clip.antiAlias,
            //     margin: EdgeInsets.zero,
            //     child: ExpansionTile(
            //       collapsedBackgroundColor: Colors.grey.shade700,
            //       collapsedTextColor: Colors.white,
            //       collapsedIconColor: Colors.white,
            //       textColor: Colors.white,
            //       iconColor: Colors.white,
            //       backgroundColor: const Color.fromARGB(255, 125, 16, 8),
            //       title: const Text('Ongoing special tournaments'),
            //       children: [
            //         Image.asset('assets/promotion/image1.jpeg'),
            //       ],
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Card(
            //     elevation: 0,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(4),
            //     ),
            //     clipBehavior: Clip.antiAlias,
            //     margin: EdgeInsets.zero,
            //     child: ExpansionTile(
            //       collapsedBackgroundColor: Colors.grey.shade700,
            //       collapsedTextColor: Colors.white,
            //       collapsedIconColor: Colors.white,
            //       textColor: Colors.white,
            //       iconColor: Colors.white,
            //       backgroundColor: const Color.fromARGB(255, 125, 16, 8),
            //       title: const Text('How do Tournaments work?'),
            //       children: [
            //         Image.asset('assets/promotion/image2.jpeg'),
            //       ],
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Card(
            //     elevation: 0,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(4),
            //     ),
            //     clipBehavior: Clip.antiAlias,
            //     margin: EdgeInsets.zero,
            //     child: ExpansionTile(
            //       collapsedBackgroundColor: Colors.grey.shade700,
            //       collapsedTextColor: Colors.white,
            //       collapsedIconColor: Colors.white,
            //       textColor: Colors.white,
            //       iconColor: Colors.white,
            //       backgroundColor: const Color.fromARGB(255, 125, 16, 8),
            //       title: const Text('Completed special tournaments'),
            //       children: [
            //         Image.asset('assets/promotion/image3.jpeg'),
            //       ],
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Card(
            //     elevation: 0,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(4),
            //     ),
            //     clipBehavior: Clip.antiAlias,
            //     margin: EdgeInsets.zero,
            //     child: ExpansionTile(
            //       collapsedBackgroundColor: Colors.grey.shade700,
            //       collapsedTextColor: Colors.white,
            //       collapsedIconColor: Colors.white,
            //       textColor: Colors.white,
            //       iconColor: Colors.white,
            //       backgroundColor: const Color.fromARGB(255, 125, 16, 8),
            //       title: const Text('Junglee Tournament Stars'),
            //       children: [
            //         Image.asset('assets/promotion/image4.jpeg'),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
