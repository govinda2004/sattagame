// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:app_installer/app_installer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class GameDownloadScreen extends StatefulWidget {
  final String packageName;
  final String intent;
  final Widget image;
  final String version;
  final String url;
  const GameDownloadScreen({
    Key? key,
    required this.packageName,
    required this.url,
    required this.version,
    required this.image,
    required this.intent,
  }) : super(key: key);

  @override
  State<GameDownloadScreen> createState() => _GameDownloadScreenState();
}

class _GameDownloadScreenState extends State<GameDownloadScreen> {
  RxDouble progress = 0.0.obs;
  RxDouble process = 0.0.obs;
  void downloadGame() async {
    await FileDownloader.downloadFile(
      url:
          'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
      onProgress: (fileName, progress1) {
        progress.value = progress1;
      },
    ).then((file) async {
      Permission.manageExternalStorage.request();
      Permission.requestInstallPackages.request().then((value) async {
        if (await Permission.requestInstallPackages.isGranted) {
          if (navigator!.canPop()) {
            navigator!.pop();
          }
          await AppInstaller.installApk(file!.path);
        }
      });
      return null;
    });
  }

  @override
  void initState() {
    downloadGame();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Downloading game',
            style: TextStyle(fontSize: 30),
          ),
          const SizedBox(height: 200),
          Obx(
            () => Flexible(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: LinearProgressIndicator(
                  value: progress.value / 100,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
