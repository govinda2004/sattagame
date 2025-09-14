import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Token extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static sendToken(var token) async {
    await http
        .post(Uri.parse("$baseUrl/api/notification/send-notification"), body: {
      "deviceToken": token,
    }).then((value) {
      if (value.statusCode == 200) {
        log("token added successfully");
      }
    }).catchError((e) {
      log(e.toString());
    });
  }
}
