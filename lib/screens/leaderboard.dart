import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../custom/custom_elevated_button.dart';
import 'addcash.dart';
import 'referrals.dart';

RxInt selected = 0.obs;
RxString subtitle = 'Rapid'.obs;

class Leaderboard extends StatefulWidget {
  final bool fromMenu;
  const Leaderboard({super.key, required this.fromMenu});

  @override
  State<Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return !widget.fromMenu
        ? Obx(
            () => Scaffold(
              backgroundColor:
                  selected.value == 0 ? const Color(0xffD1251B) : Colors.white,
              // appBar: AppBar(),
              body: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TopRow(),
                    selected.value == 0
                        ? Column(
                            children: [
                              const TopRow2(),
                              const Heading(),
                              row(),
                              button(),
                              title(),
                              Stack(
                                alignment: AlignmentDirectional.bottomCenter,
                                fit: StackFit.passthrough,
                                children: [
                                  Center(
                                    child: Stack(
                                      alignment: AlignmentDirectional.center,
                                      children: [
                                        Image.asset(
                                          'assets/6.png',
                                          height: 500,
                                        ),
                                        Text(
                                          '${subtitle.value}\nLeaderboard',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 40,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  BottomContainer(context),
                                ],
                              ),
                            ],
                          )
                        : const Referrals(),
                  ],
                ),
              ),
            ),
          )
        : Obx(
            () => Scaffold(
              backgroundColor:
                  selected.value == 0 ? const Color(0xffD1251B) : Colors.white,
              appBar: AppBar(
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/logo without background.png'),
                ),
                centerTitle: true,
                actions: [
                  CustomButton(
                    text: 'Add Cash',
                    icon: 'assets/Asset 14.svg',
                    onPress: () {
                      Get.to(() => const AddCash());
                    },
                    size: const Size(110, 45),
                    needShadow: false,
                  ),
                ],
                title: const Column(
                  children: [
                    Text(
                      'Chips',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 10,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '9750',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Icon(
                          Icons.refresh_outlined,
                          color: Colors.green,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
                iconTheme: const IconThemeData(
                  color: Color.fromARGB(255, 125, 16, 8),
                ),
              ),
              body: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TopRow(),
                    selected.value == 0
                        ? Column(
                            children: [
                              const TopRow2(),
                              const Heading(),
                              row(),
                              button(),
                              title(),
                              Stack(
                                alignment: AlignmentDirectional.bottomCenter,
                                fit: StackFit.passthrough,
                                children: [
                                  Center(
                                    child: Stack(
                                      alignment: AlignmentDirectional.center,
                                      children: [
                                        Image.asset(
                                          'assets/6.png',
                                          height: 500,
                                        ),
                                        Text(
                                          '${subtitle.value}\nLeaderboard',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 40,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  BottomContainer(context),
                                ],
                              ),
                            ],
                          )
                        : const Referrals(),
                  ],
                ),
              ),
              bottomNavigationBar: CustomBottomNavigation(
                index: 1,
                myKey: _scaffoldKey,
              ),
            ),
          );
  }

  // ignore: non_constant_identifier_names
  Container BottomContainer(BuildContext context) {
    const textStyle = TextStyle(color: Colors.white);
    const textStyle1 = TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
    );
    return Container(
      height: 160,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.red.shade400,
            Colors.red.shade700,
            Colors.purpleAccent.shade700,
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.yellow[900],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Rank',
                      style: textStyle1,
                    ),
                    Text(
                      'Player',
                      style: textStyle1,
                    ),
                    Text(
                      'Price',
                      style: textStyle1,
                    ),
                    Text(
                      'Points',
                      style: textStyle1,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xffD1251B),
                    Colors.red.shade700,
                    Colors.red.shade500,
                  ],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      '-',
                      style: textStyle,
                    ),
                    Text(
                      '763274',
                      style: textStyle,
                    ),
                    Text(
                      '02',
                      style: textStyle,
                    ),
                    Text(
                      '01',
                      style: textStyle,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.yellow,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      'assets/5.png',
                      height: 20,
                    ),
                    const Text(
                      'Rajeduh',
                      style: textStyle1,
                    ),
                    const Text(
                      '10,000',
                      style: textStyle1,
                    ),
                    const Text(
                      '260,040',
                      style: textStyle1,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Center title() {
    return const Center(
      child: Text(
        '* Opt in mandatory to join leaderboard',
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Center button() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 100,
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'JOIN for 1',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Row row() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CustomCard(
          icon: 'assets/1.png',
          text: 'Price\n75,000',
        ),
        CustomCard(
          icon: 'assets/2.png',
          text: 'Enter Criteria\nDeposit Min\n500',
        ),
        CustomCard(
          icon: 'assets/3.png',
          text: 'Duration\n20Nov - 28 Nov',
        ),
        CustomCard(
          icon: 'assets/4.png',
          text: 'Price\n75,000',
        ),
      ],
    );
  }
}

class CustomCard extends StatelessWidget {
  final String icon;
  final String text;
  final Color? color;
  const CustomCard({
    Key? key,
    required this.icon,
    required this.text,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color ?? Colors.red.shade900,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: 100,
          width: 50,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  icon,
                  height: 30,
                ),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.yellow,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Heading extends StatelessWidget {
  const Heading({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: Container(
          width: 200,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.yellow),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'Win from 75,000 ${subtitle.value}',
                style: const TextStyle(
                  color: Colors.yellow,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TopRow2 extends StatelessWidget {
  const TopRow2({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.yellow),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              onTap: () {
                subtitle.value = 'Rapid';
              },
              child: const Text('RAPID'),
            ),
            InkWell(
              onTap: () {
                subtitle.value = 'Daily';
              },
              child: const Text('DAILY'),
            ),
            InkWell(
              onTap: () {
                subtitle.value = 'Weekly';
              },
              child: const Text('WEEKLY'),
            ),
            InkWell(
              onTap: () {
                subtitle.value = 'Monthly';
              },
              child: const Text('MONTHLY'),
            ),
          ],
        ),
      ),
    );
  }
}

class TopRow extends StatefulWidget {
  const TopRow({
    Key? key,
  }) : super(key: key);

  @override
  State<TopRow> createState() => _TopRowState();
}

class _TopRowState extends State<TopRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              selected.value = 0;
            });
          },
          child: Container(
            height: 50,
            width: MediaQuery.of(context).size.width / 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red,
                  Colors.red.shade700,
                  const Color(0xffD1251B),
                ],
              ),
            ),
            child: const Center(
              child: Text(
                'CASH GAMES',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              selected.value = 1;
            });
          },
          child: Container(
            height: 50,
            width: MediaQuery.of(context).size.width / 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.yellow,
                  Colors.yellow.shade700,
                  Colors.yellow.shade900,
                ],
              ),
            ),
            child: const Center(
              child: Text(
                'REFERRALS',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
