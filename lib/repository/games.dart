import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rummy/models.dart/get_games.dart';
import 'package:rummy/repository/authentication.dart';

import '../models.dart/create_game.dart';

var createGameResponse = Get.put(CreateGame()).obs;
var cashGames = Get.put(GetGamesModel()).obs;
var practiceGames = Get.put(GetGamesModel()).obs;
var tournamentGames = Get.put(GetGamesModel()).obs;
var points = {}.obs;
var pool = {}.obs;
var deals = {}.obs;

class GamesRepo extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  createGame({
    required String gameType,
    required String gameSubtype,
    required int seats,
    required int prize,
    required int deals,
    required int entryFee,
  }) async {
    await http
        .post(
      Uri.parse('$baseUrl/api/games/create'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
      body: jsonEncode({
        "gameType": gameType,
        "gameSubType": gameSubtype,
        "seats": seats,
        "prize": prize,
        "deals": deals,
        "entryFee": entryFee,
        "status": "Active",
        "botAllowed": "Inactive",
        "jokers": {"min": 1, "max": 5},
        "middleDropScore": {"min": 1, "max": 5},
        "cardsDeckSearch": {"min": 1, "max": 5},
        "dealingCardsScore": {"min": 1, "max": 5},
        "dealCardsFetchCount": {"min": 1, "max": 5},
        "scoreDrop": {"min": 1, "max": 5},
      }),
    )
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('game creation successful');
        createGameResponse.value = CreateGame.fromJson(jsonDecode(value.body));
        notifyChildrens();
      } else {
        log('game creation unsuccessful');
      }
    });
  }

  getAllGames() async {
    await http.get(
      Uri.parse('$baseUrl/api/games/get-all-games'),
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

  getGameByType({required String type}) async {
    log("fetching $type games");
    await http.get(
      Uri.parse('$baseUrl/api/games/get-by-game-type/$type'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      log("$type games : ${value.body}");
      if (value.statusCode == 200) {
        if (type == "cash") {
          cashGames.value = GetGamesModel.fromJson(jsonDecode(value.body));
        } else if (type == "practice") {
          practiceGames.value = GetGamesModel.fromJson(jsonDecode(value.body));
        } else {
          tournamentGames.value =
              GetGamesModel.fromJson(jsonDecode(value.body));
        }
        log('games fetched successfully');
      } else {
        log('games fetching failed');
      }
    });
  }

  getGameBySubtype({required String type}) async {
    await http.get(
      Uri.parse('$baseUrl/api/games/get-by-game-sub-type/$type'),
      headers: {'Authorization': 'Bearer ${data['accessToken']}'},
    ).then((value) {
      if (value.statusCode == 200) {
        log("$type games : ${value.body}");
        if (type == "points") {
          points.value = jsonDecode(value.body) as Map;
        } else if (type == "pool") {
          pool.value = jsonDecode(value.body) as Map;
        } else {
          deals.value = jsonDecode(value.body) as Map;
        }
        log('games fetched successfully');
        return jsonDecode(value.body);
      } else {
        log('games fetching failed');
      }
    });
  }
}
