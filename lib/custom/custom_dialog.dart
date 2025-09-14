import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDialog {
  static showDialog(List<Widget> children, String title) {
    Get.defaultDialog(
      title: title,
      content: SizedBox(
        // height: 300,
        // width: 300,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
