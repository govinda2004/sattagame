// ignore_for_file: invalid_use_of_protected_member, body_might_complete_normally_catch_error

import 'dart:convert' show jsonDecode;
import 'dart:developer' show log;

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/custom/toast.dart';
import 'package:rummy/screens/navigation.dart';
import 'package:rummy/screens/otp.dart';
import 'package:rummy/screens/register.dart';

var data = {}.obs;

var playerData = {}.obs;

class Auth extends GetxController {
  static String baseUrl = "http://api.newtonrummy.com";

  Future register({
    username,
    phone,
    email,
    password,
    cpassword,
    required String referral,
  }) async {
    await http.post(
      Uri.parse('$baseUrl/api/player/signup'),
      body: {
        // "userName": username,
        // "email": email,
        "phone": phone,
        if (referral.isNotEmpty) "referId": referral,
        // "password": password,
        // "confirmPassword": cpassword
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('registration successful');
        Toast.myToast(content: 'Registration Successful');
        data.value = jsonDecode(value.body) as Map;
        log(data.value.toString());
        Get.offAll(() => OTPVerification(isSignup: true, phone: phone));
      } else {
        Toast.myToast(content: 'Registration Unsuccessful');
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  static verifyOtpForSignup(String phone, String otp) async {
    await http.post(
      Uri.parse('$baseUrl/api/player/verify-otp'),
      body: {
        "phone": phone,
        "otp": otp,
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log("OTP Verified");
        Toast.myToast(content: "OTP Verified");
        data.value = jsonDecode(value.body) as Map;
        log(data.value.toString());
        Get.offAll(() => Register(isLogin: true));
      } else {
        Toast.myToast(content: 'Verification Failed');
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  static getPlayerDetails() async {
    await http.get(
      Uri.parse("$baseUrl/api/player/${data["playerId"]}"),
      headers: {"Authorization": "Bearer ${data['accessToken']}"},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('player data fetched');
        playerData.value = jsonDecode(value.body) as Map;
        return playerData.value;
      } else {
        log('unable to fetch player data');
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  // userName,
  // firstName,
  // middleName,
  // lastName,
  // email,
  // phone,
  // gender,
  // birthday,
  // addressLineOne,
  // addressLineTwo,
  // city,
  // state,
  // pincode,

  updateDetails({required Map body}) async {
    log("changing user details ${body.toString()}");
    await http
        .put(Uri.parse('$baseUrl/api/player/update-player/${data["playerId"]}'),
            headers: {"Authorization": "Bearer ${data['accessToken']}"},
            body: body)
        .then((value) {
      if (value.statusCode == 200) {
        log('Details updated');
        log(value.body);
        log(value.statusCode.toString());
        Toast.myToast(content: 'Details Updated');
        playerData.value = jsonDecode(value.body) as Map;
        log(data.value.toString());
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  Future loginPhone({phone, bool? canPush = true}) async {
    await http.post(
      Uri.parse('$baseUrl/api/player/signin-two'),
      body: {
        'phone': phone,
      },
    ).then((value) {
      log(value.body.toString());
      if (value.statusCode == 200) {
        if (canPush!) {
          Get.to(
            () => OTPVerification(
              phone: phone,
              isSignup: false,
            ),
          );
        }
        Toast.myToast(content: 'OTP sent');
        data.value = jsonDecode(value.body) as Map;
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  verifyLoginOtp({phone, otp}) async {
    await http.post(
      Uri.parse('$baseUrl/api/player/verify-otp'),
      body: {
        'phone': phone,
        'otp': otp,
      },
    ).then((value) async {
      await GetStorage.init();
      log(value.body);
      if (value.statusCode == 200) {
        Toast.myToast(content: 'Login Successful');
        data.value = jsonDecode(value.body) as Map;
        await GetStorage().write(
          "accessToken",
          jsonDecode(value.body)["accessToken"]["token"],
        );
        await GetStorage().write(
          "playerId",
          jsonDecode(value.body)["playerId"],
        );
        await GetStorage().write(
          "refreshToken",
          jsonDecode(value.body)["refreshToken"]["token"],
        );
        data.value["accessToken"] = jsonDecode(value.body)["accessToken"];
        Get.offAll(() => const Navigation(index: 2));
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  verifySignupOtp({phone, otp}) async {
    await http.post(
      Uri.parse('$baseUrl/api/player/verify-otp-for-signup'),
      body: {
        'phone': phone,
        'otp': otp,
      },
    ).then((value) {
      if (value.statusCode == 200) {
        Toast.myToast(content: 'OTP Verified');
        log('signup otp verified successfully');
        data.value = jsonDecode(value.body) as Map;
        Get.offAll(() => Register(isLogin: true));
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  signOut() async {
    await http.post(
      Uri.parse("$baseUrl/api/player/signout"),
      headers: {
        "Authorization": 'Bearer ${data['accessToken']}',
      },
    ).then((value) {
      if (value.statusCode == 200) {
        Toast.myToast(content: 'Signed Out Successfully');
        data.value = jsonDecode(value.body) as Map;
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  Future signInEmail({email, password}) async {
    await http.post(
      Uri.parse("$baseUrl/api/player/signin-one"),
      body: {
        "email": email,
        "password": password,
      },
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('sign in successful');
        Toast.myToast(content: 'Successfully Logged In');
        data.value = jsonDecode(value.body) as Map;
      } else {
        Toast.myToast(
            content:
                'Sign In Unsuccessful.. ${jsonDecode(value.body)['message']}');
      }
    }).catchError((e) {
      log(e.toString());
    });
  }
}
