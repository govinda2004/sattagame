import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

class CalculatePoints extends StatefulWidget {
  const CalculatePoints({super.key});

  @override
  State<CalculatePoints> createState() => _CalculatePointsState();
}

class _CalculatePointsState extends State<CalculatePoints> {
  var value3 = 10.0;

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.yellow[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Container(
                      color: Colors.amberAccent,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'How points are calculated?',
                              style: TextStyle(
                                color: Colors.red[900],
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Total Points = \nTable Entry Fee X (Number of Games Played) / 100',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    EasyRichText(
                      "Example: If you play 5 games at Rs. 80 table, your\npoints would be 80 X 5 / 100 = 4 Points",
                      defaultStyle: const TextStyle(
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.center,
                      patternList: [
                        EasyRichTextPattern(
                          targetString: 'Example:',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Text(
            'CHOOSE YOUR ENTRY FEES: RS. 76',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black12,
                foregroundColor: Colors.white,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      value3--;
                    });
                  },
                  child: const Icon(
                    Icons.remove,
                    color: Colors.red,
                  ),
                ),
              ),
              SizedBox(
                width: 200,
                child: Slider(
                  min: 1,
                  max: 800,
                  onChanged: (value) {
                    setState(() {
                      value3 = value;
                    });
                  },
                  value: value3,
                  activeColor: Colors.amber,
                ),
              ),
              CircleAvatar(
                backgroundColor: Colors.black12,
                foregroundColor: Colors.white,
                radius: 15,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      value3++;
                    });
                  },
                  child: const Icon(
                    Icons.add,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
          const Text(
            'No. of games you want to play:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: 250,
              child: TextField(
                controller: controller,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'No. of Games',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
          CustomButton(
            text: 'Calculate',
            onPress: () {},
            size: const Size(150, 40),
            needShadow: false,
            color: Colors.amber[800],
          ),
          const Text(
            'LEADERBOARD POINT EARNED:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 33,
              width: 130,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black26),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(
                child: Text(
                  '0 Points',
                  style: TextStyle(
                    color: Colors.red[900],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          CustomButton(
            text: 'Play Now',
            onPress: () {},
            size: const Size(150, 40),
            needShadow: false,
          ),
        ],
      ),
    );
  }
}
