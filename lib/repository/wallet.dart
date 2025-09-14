import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/custom/toast.dart';
import 'package:rummy/repository/authentication.dart';

var wallet = {}.obs;
// var wallet = {"Wallets": {}}.obs;

class Wallet extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static createWallet({required Map body}) async {
    log(data['accessToken']);
    await http.post(
      Uri.parse('$baseUrl/api/wallet/'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
      body: {
        "player": data["playerId"],
        "bot": "625976673f2105eaaac47e60",
        "funChips": 20,
        "inPlayFunChips": 8,
        "realChipsDeposit": 15,
        "inPlayRealChips": 10,
        "realChipsWithdrawl": 2,
        "rewardPoints": 5,
        "totalBonus": 2,
        "activeBonus": 6,
        "releaseBonus": 4,
        "pendingBonus": 7
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('notifications fetched');
      } else {
        log('failed to fetch notification');
      }
    });
  }

  static getWalletDetails() async {
    await http
        .get(Uri.parse("$baseUrl/api/wallet/${data["playerId"]}"))
        .then((value) {
      if (value.statusCode == 200) {
        log("wallet details fetched ${value.body}");
        wallet.value = jsonDecode(value.body);
        return jsonDecode(value.body);
      } else {
        log("failed to fetch wallet details ${value.body}");
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  static Future addMoney({
    required Map body,
    required String playerId,
    required num amount,
  }) async {
    log(data['accessToken']);
    if (playerData["kyc"] == "verified") {
      await http
          .put(
        Uri.parse('$baseUrl/api/wallet/add-amount/${data["playerId"]}'),
        headers: {'Authorization': 'Bearer ${data['accessToken']}'},
        body: jsonEncode({
          "amount": amount,
          "currency": "INR",
        }),
      )
          .then((value) {
        log(value.body);
        if (value.statusCode == 200) {
          log('money added');
          Toast.myToast(content: "Money Added Successfully");
        } else {
          log('failed to add money');
          Toast.myToast(content: jsonDecode(value.body)["message"]);
        }
      });
    } else {
      Toast.myToast(content: "Please Verify Your Account First!");
    }
  }

  static verifyPayment({required Map body}) async {
    log(data['accessToken']);
    await http.put(
      Uri.parse('$baseUrl/api/wallet/verify-order'),
      headers: {
        'Authorization': 'Bearer ${data['accessToken']}',
        'x-razorpay': '',
        'signature': '',
      },
      body: {
        "razorpay_payment_id": "pay_29QQoUBi66xm2f",
        "razorpay_order_id": "order_9A33XWu170gUtm",
        "razorpay_signature":
            "9ef4dffbfd84f1318f6739a3ce19f9d85851857ae648f114332d8401e0949a3d"
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('notifications fetched');
      } else {
        log('failed to fetch notification');
      }
    });
  }
}
