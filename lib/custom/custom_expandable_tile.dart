import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomExpandableTile extends StatelessWidget {
  final String text;
  final bool expanded;
  final Widget child;
  final IconData icons; // Moved `icons` to be an actual property

  const CustomExpandableTile({
    Key? key,
    required this.text,
    required this.expanded,
    required this.child,
    required this.icons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5), // Spacing between tiles
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ExpansionTile(
        title: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: CircleAvatar(
          radius: 20, // Adjust the size of the circle
          backgroundColor: Color.fromARGB(255, 125, 16, 8),
          child: Icon(
            icons,
            size: 20,
            color:Colors.white, // Icon color
          ),
        ),
        initiallyExpanded: expanded,
        backgroundColor: const Color.fromARGB(255, 212, 207, 207),
        textColor: const Color(0xffD1251B),
        iconColor: Colors.grey[700],
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: child,
          ),
        ],
      ),
    );
  }
}
