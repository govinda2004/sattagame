// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

import '../../addcash.dart';

class FreeTournament extends StatelessWidget {
  FreeTournament({super.key});

  var textStyle = const TextStyle(
    color: Color.fromARGB(255, 99, 7, 7),
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  var textStyle2 = const TextStyle(fontSize: 8);

  var textStyle3 = const TextStyle(
    fontSize: 12,
    color: Colors.black,
  );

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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Free Rummy Tournaments',
                  style: textStyle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Some text ' * 10,
                  style: textStyle3,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Biggest Freerolls Everyday',
                  style: textStyle,
                ),
              ),
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'GTD Jackpots Every Hour',
                  style: textStyle,
                ),
              ),
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'How to Play',
                  style: textStyle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Some text ' * 10,
                  style: textStyle3,
                ),
              ),
              CustomButton(
                text: 'Play Now',
                onPress: () {},
                size: const Size(100, 30),
                needShadow: false,
                textSize: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Table(textStyle2: textStyle2),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    'Daily Jackpots',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Table(textStyle2: textStyle2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Table extends StatelessWidget {
  const Table({
    Key? key,
    required this.textStyle2,
  }) : super(key: key);

  final TextStyle textStyle2;

  @override
  Widget build(BuildContext context) {
    return DataTable(
      headingRowColor: MaterialStateColor.resolveWith(
        (states) => const Color.fromARGB(255, 104, 8, 8),
      ),
      headingTextStyle: const TextStyle(
        fontSize: 16,
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),
      border: TableBorder.all(color: Colors.grey),
      columns: [
        DataColumn(
          label: Text(
            'Tournament\nName',
            style: textStyle2,
          ),
        ),
        DataColumn(
          label: Text(
            'Tournament\nName',
            style: textStyle2,
          ),
        ),
        DataColumn(
          label: Text(
            'Tournament\nName',
            style: textStyle2,
          ),
        ),
        DataColumn(
          label: Text(
            'Tournament\nName',
            style: textStyle2,
          ),
        ),
      ],
      rows: [
        DataRow(
          cells: [
            DataCell(Text(
              'Data',
              style: textStyle2,
            )),
            DataCell(Text(
              'Data',
              style: textStyle2,
            )),
            DataCell(Text(
              'Data',
              style: textStyle2,
            )),
            DataCell(Text(
              'Data',
              style: textStyle2,
            )),
          ],
        ),
      ],
    );
  }
}
