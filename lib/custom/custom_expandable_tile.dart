import 'package:flutter/material.dart';

class CustomExpandableTile extends StatelessWidget {
  final String text;
  final bool expanded;
  final Widget child;
  const CustomExpandableTile({
    Key? key,
    required this.text,
    required this.expanded,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 10,
            spreadRadius: 2,
          )
        ],
      ),
      child: ExpansionTile(
        title: Text(text),
        // leading: const Icon(Icons.arrow_drop_down),
        initiallyExpanded: false,
        backgroundColor: const Color.fromARGB(255, 212, 207, 207),
        textColor: const Color(0xffD1251B),
        iconColor: Colors.grey[700],
        children: [
          child,
        ],
      ),
    );
  }
}
