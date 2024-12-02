import 'dart:developer';

import 'package:clipboard/clipboard.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

import '../../custom/toast.dart';

class CustomCard extends StatelessWidget {
  final Map data;
  const CustomCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: SizedBox(
        width: 200,
        height: 180,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['details'],
                  style: const TextStyle(
                    color: Color.fromARGB(255, 230, 22, 18),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Min Deposit Rs.${data['min_deposit']}',
                  style: const TextStyle(
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text(
                      'Code',
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 5),
                    DottedBorder(
                      color: const Color.fromARGB(255, 230, 22, 18),
                      child: Text(
                        data['title'],
                        style: const TextStyle(
                          color: Color.fromARGB(255, 230, 22, 18),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        FlutterClipboard.copy(data['title']).then((value) {
                          log('copied');
                          Toast.myToast(content: 'Code Copied to clipboard');
                        });
                      },
                      icon: const Icon(
                        Icons.copy,
                        size: 15,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        text: 'Deposit Now',
                        onPress: () {},
                        size: const Size(80, 30),
                        needShadow: false,
                        paddingNeeded: false,
                      ),
                      TextButton(
                        onPressed: () {
                          Toast.myToast(content: 'No details available');
                        },
                        child: const Text(
                          'Details',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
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
