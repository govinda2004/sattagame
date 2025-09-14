import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'authentication.dart';

class Documents extends GetxController {
  // static String baseUrl = 'http://api.newtonrummy.com';
  static String baseUrl = 'https://server.newtonrummy.com';

  static uploadDocs({
    aadhar1,
    aadhar2,
    pan,
    addressProof,
    aadharNumber,
    panNumber,
  }) async {
    // log("${data['playerId']}");
    // await http.post(
    //   Uri.parse('$baseUrl/api/player/upload-docs/${data['playerId']}'),
    //   headers: {
    //     "Authorization": 'Bearer ${data['accessToken']}',
    //   },
    //   body: {
    //     "aadharOne": base64Encode(aadhar1),
    //     "aadharTwo": base64Encode(aadhar2),
    //     "pan": base64Encode(pan),
    //     "addressProof": base64Encode(addressProof),
    //   },
    // ).then((value) {
    //   log(value.body);
    //   if (value.statusCode == 200) {
    //     log('documents uploaded successfully');
    //   } else {
    //     log('document upload failed');
    //   }
    // }).catchError((e) {
    //   log(e.toString());
    // });

    try {
      var headers = {'Authorization': 'Bearer ${data['accessToken']}'};
      var request =
          http.MultipartRequest('POST', Uri.parse('$baseUrl/api/kyc/apply'));
      request.fields.addAll({
        'aadharNumber': aadharNumber,
        'panNumber': panNumber,
        'id': data["playerId"],
      });
      request.files.add(http.MultipartFile.fromBytes('aadharOne', aadhar1));
      request.files.add(http.MultipartFile.fromBytes('aadharTwo', aadhar2));
      request.files.add(http.MultipartFile.fromBytes('pan', pan));
      request.files
          .add(http.MultipartFile.fromBytes('addressProof', addressProof));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var result = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        debugPrint(result);
      } else {
        debugPrint(response.reasonPhrase);
        debugPrint(result);
        Fluttertoast.showToast(
          msg: jsonDecode(result)["message"]
              .toString()
              .capitalizeFirst
              .toString(),
        );
      }
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }
}
