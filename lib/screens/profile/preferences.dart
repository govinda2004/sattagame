import 'package:flutter/material.dart';

class Preferences extends StatefulWidget {
  const Preferences({super.key});

  @override
  State<Preferences> createState() => _PreferencesState();
}

class _PreferencesState extends State<Preferences> {
  bool check1 = true, check2 = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CheckboxListTile(
              value: check1,
              activeColor: Colors.red,
              onChanged: (bool? val) {
                setState(() {
                  check1 = val!;
                });
              },
              title: const Text('I want to receive promotional email.'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile(
              value: check2,
              activeColor: Colors.red,
              onChanged: (bool? val) {
                setState(() {
                  check2 = val!;
                });
              },
              title: const Text('I want to receive promotional sms.'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            // CustomButton(
            //   text: 'Save',
            //   onPress: () {},
            // ),
          ],
        ),
      ),
    );
  }
}
