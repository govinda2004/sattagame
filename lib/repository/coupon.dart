import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/repository/authentication.dart';

RxMap coupons = {}.obs;

class Coupon extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static createCoupon({required Map body}) async {
    await http
        .post(
      Uri.parse('$baseUrl/api/coupon/create-coupon'),
      headers: {"Authorization": 'Bearer ${data['accessToken']}'},
      body: body,
    )
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('coupon created successfully');
      } else {
        log('coupon creation unsuccessful');
      }
    });
  }

  static getAllCoupons() async {
    await http.get(
      Uri.parse('$baseUrl/api/coupon/get-all-coupon'),
      headers: {"Authorization": 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('coupon fetched successfully');
        coupons.value = jsonDecode(value.body) as Map;
      } else {
        log('coupon fetching failed');
      }
    });
  }
}
