import 'dart:developer' show log;

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../custom/toast.dart';
import 'authentication.dart';

class ReferEarn extends GetxController {
  var baseUrl = "https://api.newtonrummy.com";
  final bonus = {}.obs;

  referByUserId(referringPlayerId, playerId, int referralCode) async {
    await http.post(
      Uri.parse('$baseUrl/api/refer-and-earn/refer-by-userId'),
      headers: {
        "Authorization": 'Bearer ${data['accessToken']}',
      },
      body: {
        "referringPlayerId": referringPlayerId,
        "playerId": "${data["playerId"]}",
        "referralCode": referralCode,
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('referral send successfully');
        Toast.myToast(content: 'Referral Sent');
      } else {
        log('failed to send referral');
        Toast.myToast(content: 'Failed to send referral');
      }
    }).catchError((e) {
      log(e.toString());
    });
  }
}
