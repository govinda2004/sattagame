import 'package:flutter/material.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/styles/styles.dart';

class Challenger extends StatefulWidget {
  const Challenger({super.key});

  @override
  State<Challenger> createState() => _ChallengerState();
}

class _ChallengerState extends State<Challenger> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Rummy Challenger',
              style: boldTextStyle.copyWith(fontSize: 15),
            ),
          ),
          const Divider(
            color: Color(0xffD1251B),
            thickness: 2,
          ),
          const SizedBox(height: 100),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: ChallengerWidget(),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: ChallengerWidget(),
          ),
        ],
      ),
    );
  }
}

class ChallengerWidget extends StatelessWidget {
  const ChallengerWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      borderOnForeground: false,
      shadowColor: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Container(
          decoration: BoxDecoration(
            // border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(5),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Challenger Series',
                    style: TextStyle(
                      color: Color(0xffD1251B),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green.shade900),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(5),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 5,
                            backgroundColor: Colors.green,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            'Live',
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'In prizes mini + mega prices',
                        style: TextStyle(fontSize: 10),
                      ),
                      const Text(
                        'Rs. 4,00,0000',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Fees: 3% of cash game winning',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.yellow.shade900,
                        ),
                      ),
                    ],
                  ),
                  CustomButton(
                    text: 'Opt In',
                    onPress: () {},
                    size: const Size(80, 45),
                    needShadow: false,
                  ),
                  Container(
                    height: 45,
                    width: 100,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.yellow.shade900,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'View Details',
                        style: TextStyle(
                          color: Colors.yellow.shade900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        'Prize Distribution',
                        style: small,
                      ),
                      Text(
                        '(Rs. 200000 mega + Rs. 200000 mini)',
                        style: smallBold,
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Rummy challenger duration',
                        style: small,
                      ),
                      Text(
                        'xx october to xx october',
                        style: smallBold,
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        'Current Challenge Ends in',
                        style: small,
                      ),
                      Text(
                        'xx:xx:xx',
                        style: smallBold,
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Variant',
                        style: small,
                      ),
                      Text(
                        'Points 6 player',
                        style: smallBold,
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Entry fee',
                        style: small,
                      ),
                      Text(
                        'More than Rs. 60',
                        style: smallBold,
                      )
                    ],
                  ),
                ],
              ),
              const ExpansionTile(
                title: Center(child: Text('Show Schedule')),
                children: [],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
