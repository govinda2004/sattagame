import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:rummy/repository/authentication.dart';

class Bots {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static createBulkBots({required Map body}) async {
    await http
        .post(
      Uri.parse('$baseUrl/api/bot/bulk-create'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
      body: body,
    )
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('bulk bot creation successful');
      } else {
        log('bulk bot creation unsuccessful');
      }
    });
  }

  static deleteAllBots() async {
    await http.delete(
      Uri.parse('$baseUrl/api/bot/delete-all'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('all bots deleted successfully');
      } else {
        log('bot deletion failed');
      }
    });
  }

  static createBot({required Map body}) async {
    await http
        .post(
      Uri.parse('$baseUrl/api/bot/create'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
      body: body,
    )
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('bot created successfully');
      } else {
        log('bot creation failed');
      }
    });
  }

  static getBots({required String type}) async {
    await http.get(
      Uri.parse('$baseUrl/api/bot/get-by-play/$type'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('games fetched successfully');
      } else {
        log('games fetching failed');
      }
    });
  }
}
