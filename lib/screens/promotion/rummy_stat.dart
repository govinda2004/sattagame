import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

import '../addcash.dart';

class RummyStats extends StatefulWidget {
  const RummyStats({super.key});

  @override
  State<RummyStats> createState() => _RummyStatsState();
}

class _RummyStatsState extends State<RummyStats> {
  int selected = 0, selected1 = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          children: [
            const SizedBox(height: 200),
            topRow(context),
            selected == 0
                ? Divider(
                    endIndent: MediaQuery.of(context).size.width / 1.5,
                    thickness: 4,
                  )
                : Divider(
                    indent: MediaQuery.of(context).size.width / 2,
                    thickness: 4,
                  ),
            weeklyMonthly(),
            card(),
            month(context),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomCardGames(),
                CustomCardGames(),
              ],
            ),
            const SizedBox(height: 10),
            const CustomCardGames1(),
            selected == 1 ? const SizedBox(height: 10) : Container(),
            selected == 1 ? const CustomCardGames1() : Container(),
            CustomButton(
              text: 'Keep Playing',
              onPress: () {},
              size: const Size(230, 50),
              needShadow: false,
              textSize: 25,
            ),
          ],
        ),
      ),
    );
  }

  Padding month(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Divider(
          //   indent: 20,
          //   endIndent: MediaQuery.of(context).size.width * 0.4,
          //   thickness: 2,
          //   color: Colors.black,
          // ),
          Text(
            'January 2023',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Divider(
          //   indent: MediaQuery.of(context).size.width * 0.3,
          //   endIndent: 20,
          //   thickness: 2,
          //   color: Colors.black,
          // ),
        ],
      ),
    );
  }

  Padding card() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [
              Colors.purple.shade400,
              Colors.purple.shade600,
              Colors.purple.shade900,
            ],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 35,
                backgroundColor: Colors.white,
                child: Icon(Icons.auto_awesome),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '78364bnsch67',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Text(
                  'Joined on 03 Oct 2022',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.share,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row weeklyMonthly() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              selected1 = 0;
            });
          },
          child: CustomSelection(
            color: selected1 == 0 ? Colors.blue.shade900 : Colors.grey,
            title: 'WEEKLY',
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              selected1 = 1;
            });
          },
          child: CustomSelection(
            color: selected1 == 1 ? Colors.blue.shade900 : Colors.grey,
            title: 'MONTHLY',
          ),
        ),
      ],
    );
  }

  Row topRow(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              selected = 0;
            });
          },
          child: SizedBox(
            width: MediaQuery.of(context).size.width / 2,
            child: const Center(child: Text('CASH GAMES')),
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              selected = 1;
            });
          },
          child: SizedBox(
            width: MediaQuery.of(context).size.width / 2,
            child: const Center(child: Text('TOURNAMENT')),
          ),
        ),
      ],
    );
  }
}

class CustomCardGames extends StatelessWidget {
  const CustomCardGames({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.45,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'CASH GAMES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Icon(
                  Icons.leaderboard,
                  color: Colors.white,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.blue.shade100,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      '0\nWON',
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '0\nWINNINGS',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCardGames1 extends StatelessWidget {
  const CustomCardGames1({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.95,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'CASH GAMES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Icon(
                  Icons.leaderboard,
                  color: Colors.white,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.blue.shade100,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      '0\nWON',
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '0\nWINNINGS',
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '0\nGAMES WON',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomSelection extends StatelessWidget {
  const CustomSelection({
    Key? key,
    required this.title,
    required this.color,
  }) : super(key: key);

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
