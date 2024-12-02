import 'package:flutter/material.dart';
import 'package:rummy/custom/custom_elevated_button.dart';

class CustomTournament extends StatelessWidget {
  final String title1;
  final String title2;
  final String subtitle;
  final Color color;
  final Function() onTap;
  final Function() knowMore;
  const CustomTournament({
    super.key,
    required this.title1,
    required this.color,
    required this.onTap,
    required this.knowMore,
    required this.subtitle,
    required this.title2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title1,
                style: TextStyle(
                  color: Colors.yellow[700],
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title2,
                style: TextStyle(
                  color: Colors.yellow[700],
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(
                endIndent: 30,
                color: Colors.white,
                thickness: 1.2,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                    text: 'Join Now',
                    onPress: onTap,
                    size: const Size(80, 28),
                    needShadow: false,
                    textSize: 8,
                    paddingNeeded: false,
                  ),
                  InkWell(
                    onTap: knowMore,
                    child: const Text(
                      'Know More',
                      style: TextStyle(
                        fontSize: 8,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
