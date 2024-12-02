import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/repository/tournament.dart';
import 'package:rummy/screens/lobby/tournament/tournament_free.dart';

import '../../../custom/custom_tab_container.dart';
import 'tournament_all.dart';
import 'tournament_cash.dart';

class Tournament extends StatefulWidget {
  const Tournament({super.key});

  @override
  State<Tournament> createState() => _TournamentState();
}

class _TournamentState extends State<Tournament> {
  var index = 0;

  @override
  void initState() {
    super.initState();
    Tournaments().getAllTournaments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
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
                        title: 'ALL',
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
                        title: 'CASH',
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
                        title: 'FREE',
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
            index == 0 ? const TournamentAll() : Container(),
            index == 1 ? const TournamentCash() : Container(),
            index == 2 ? const TournamentFree() : Container(),
          ],
        ),
      ),
      floatingActionButton: index == 0
          ? InkWell(
              onTap: () {
                filters();
              },
              child: const CircleAvatar(
                backgroundColor: Colors.amber,
                radius: 20,
                child: Center(
                  child: Icon(
                    Icons.filter_alt_sharp,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
              ),
            )
          : null,
    );
  }

  void filters() {
    const textStyle = TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w600,
      fontSize: 15,
    );

    const textStyle1 = TextStyle(
      color: Colors.black,
      fontSize: 12,
    );

    RxBool fee = false.obs,
        status = false.obs,
        prizes = false.obs,
        entry = false.obs;
    RxBool fee2 = false.obs,
        status2 = false.obs,
        prizes2 = false.obs,
        entry2 = false.obs;
    RxBool fee3 = false.obs, prizes3 = false.obs, entry3 = false.obs;

    Get.bottomSheet(
      Container(
        height: 430,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text(
                    'Entry Fee',
                    style: textStyle,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Low'),
                        labelStyle: textStyle1,
                        selected: fee.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            fee.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Medium'),
                        labelStyle: textStyle1,
                        selected: fee2.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            fee2.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Hard'),
                        labelStyle: textStyle1,
                        selected: fee3.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            fee3.value = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text(
                    'Status',
                    style: textStyle,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Open for Registration'),
                        labelStyle: textStyle1,
                        selected: status.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            status.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Upcoming'),
                        labelStyle: textStyle1,
                        selected: status2.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            status2.value = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text(
                    'Prizes',
                    style: textStyle,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Cash'),
                        labelStyle: textStyle1,
                        selected: prizes.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            prizes.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Ticket'),
                        labelStyle: textStyle1,
                        selected: prizes2.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            prizes2.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Cash + Ticket'),
                        labelStyle: textStyle1,
                        selected: prizes3.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            prizes3.value = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text(
                    'Entry',
                    style: textStyle,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Cash'),
                        labelStyle: textStyle1,
                        selected: entry.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            entry.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Free'),
                        labelStyle: textStyle1,
                        selected: entry2.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            entry2.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Ticket'),
                        labelStyle: textStyle1,
                        selected: entry3.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            entry3.value = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ChoiceChip(
                        label: const Text('Cash + Ticket'),
                        labelStyle: textStyle1,
                        selected: entry.value,
                        disabledColor: Colors.white,
                        selectedColor: Colors.blue,
                        onSelected: (value) {
                          setState(() {
                            entry.value = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black45,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    CustomButton(
                      text: 'OK',
                      onPress: () {
                        Get.back();
                      },
                      size: const Size(70, 30),
                      needShadow: false,
                      textSize: 10,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
