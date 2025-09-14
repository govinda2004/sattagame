// ignore_for_file: prefer_typing_uninitialized_variables

import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'authentication.dart';

var allTournaments;

class Tournaments extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  getAllTournaments() async {
    log(data['accessToken']);
    await http.get(
      Uri.parse('$baseUrl/api/tournament/get-all'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('tournaments fetched');
        allTournaments = jsonDecode(value.body);
      } else {
        log('cannot fetch tournaments');
      }
    });
  }

  getTournamentByDate({required String date}) async {
    log(data['accessToken']);
    await http.get(
      Uri.parse('$baseUrl/api/tournament/get-by-from-date/$date'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('tournaments fetched');
        allTournaments.value = jsonDecode(value.body);
      } else {
        log('cannot fetch tournaments');
      }
    });
  }

  getTournamentByType({required String type}) async {
    log(data['accessToken']);
    await http.get(
      Uri.parse('$baseUrl/api/tournament/get-by-from-date/$type'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('tournaments fetched');
        allTournaments.value = jsonDecode(value.body);
      } else {
        log('cannot fetch tournaments');
      }
    });
  }

  joinTournament({
    required String tournamentId,
    required String feeType,
    required int entryFee,
  }) async {
    await http.post(
      Uri.parse('$baseUrl/api/joinTournament/create'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
      body: {
        "playerId": data['playerId'],
        "tournamentId": tournamentId,
        "entryFeeType": feeType,
        "entryFee": entryFee,
      },
    ).then((value) {
      if (value.statusCode == 200) {
        log(value.body);
        return jsonDecode(value.body);
      }
    }).catchError((e) {
      log(e.toString());
    });
  }

  Future<Map<String, dynamic>?> getTournamentDetails(String id) async {
    Map<String, dynamic>? returnData;
    await http.get(
      Uri.parse('$baseUrl/api/tournament/get-by-tournament-id/$id'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log("details are ${value.body}");
      if (value.statusCode == 200) {
        returnData = jsonDecode(value.body);
      }
    }).catchError((e) {
      log(e.toString());
    });
    return returnData;
  }
}
