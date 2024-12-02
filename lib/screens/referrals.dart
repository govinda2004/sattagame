import 'package:flutter/material.dart';

class Referrals extends StatelessWidget {
  const Referrals({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var textStyle = TextStyle(color: Colors.red.shade900);
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.90,
              child: Center(
                child: Text(
                  'Wagerers',
                  style: TextStyle(
                    color: Colors.red.shade900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Icon(
              Icons.calendar_month,
              color: Colors.red.shade900,
            ),
          ],
        ),
        Divider(color: Colors.red.shade900),
        DefaultTextStyle(
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  const Icon(Icons.attach_money),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Price Amount'),
                      Text(
                        'Rs. 100,000',
                        style: textStyle,
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  const Text('Time Period'),
                  Text(
                    '01 Jan - 07 Jan',
                    style: textStyle,
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.attach_money),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('No.of winners'),
                      Text(
                        '15',
                        style: textStyle,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Center(
          child: TextButton(
            child: const Text(
              'Know More',
              style: TextStyle(
                color: Colors.grey,
                decoration: TextDecoration.underline,
              ),
            ),
            onPressed: () {},
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            color: const Color(0xff660403),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Player / Rank',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Prize / Points',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
            color: const Color.fromARGB(255, 230, 211, 36),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'You\n-Rank',
                    textAlign: TextAlign.center,
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Text(
                      'Rs 0\n0 Points',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          child: false == true
              ? ListView.builder(
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                        ),
                        child: ListTile(
                          leading: Text('${index + 1}'),
                          title: const Text('ashf7123yrhfjwe'),
                          trailing: const Text(
                            'Rs. 25,000\n3223 Points',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    );
                  },
                )
              : const Center(
                  child: Text('Referrals not available'),
                ),
        )
      ],
    );
  }
}
