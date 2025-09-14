import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/repository/authentication.dart';

class Withdraw extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';


  static withdrawById({required String id, required Map body}) async {
    await http
        .post(
      Uri.parse('$baseUrl/api/withdraw/withdraw-by-userId/$id'),
      headers: {"Authorization": 'Bearer ${data['accessToken']}'},
      body: jsonEncode(body),
    )
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('withdraw successful');
      } else {
        log('withdraw unsuccessful');
      }
    });
  }
}
