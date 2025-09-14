import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'authentication.dart';

RxList states = [].obs;

class States {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  getAllStates() async {
    log(data['accessToken']);
    await http.get(
      Uri.parse('$baseUrl/api/state/get-all-state'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('fetched states');
        states.value = value.body as List;
      } else {
        log('cannot fetch states');
      }
    });
  }
}
