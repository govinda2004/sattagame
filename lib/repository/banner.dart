import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import '../models.dart/get_banners.dart';

AppBanners? bannerData;

class Banners {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static List banners = [
    'Home-Page',
    'Login-Page',
    'Registration-Page',
    'Promotion-Page',
    'Leaderboard-Page',
  ];

  static getBannerByPosition({required int index}) async {
    await http
        .get(Uri.parse(
            "$baseUrl/api/banner/get-banner-by-position/${banners[index]}"))
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('banners fetched');
        bannerData = AppBanners.fromJson(jsonDecode(value.body));
      } else {
        log('failed to fetch banners');
      }
    });
  }

  static getBannerByName({required int index}) async {
    await http
        .get(Uri.parse(
            "$baseUrl/api/banner/get-banner-by-name/${banners[index]}"))
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('banners fetched');
        bannerData = AppBanners.fromJson(jsonDecode(value.body));
      } else {
        log('failed to fetch banners');
      }
    });
  }

  static getAllBanners() async {
    await http
        .get(Uri.parse("$baseUrl/api/banner/get-all-banner"))
        .then((value) {
      log(value.body);
      if (value.statusCode == 200) {
        log('banners fetched');
        bannerData = AppBanners.fromJson(jsonDecode(value.body));
      } else {
        log('failed to fetch banners');
      }
    });
  }
}
