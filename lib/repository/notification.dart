import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/repository/authentication.dart';

RxMap notifications = {}.obs;

class Notifications extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  getAllNotification() async {
    await http.get(
      Uri.parse('$baseUrl/api/notification/get-all'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('notifications fetched');
        notifications.value = jsonDecode(value.body) as Map;
      } else {
        log('failed to fetch notification');
      }
    });
  }
}
