// ignore_for_file: prefer_typing_uninitialized_variables

import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/repository/authentication.dart';

class TransactionsRepo extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  getTransactions() async {
    await http.get(
      Uri.parse(
          "$baseUrl/api/transaction/get-transactions-by-userId/${data["playerId"]}"),
      headers: {"Authorization": 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        return jsonDecode(value.body);
      }
    }).catchError((e) {
      log(e.toString());
    });
  }
}
