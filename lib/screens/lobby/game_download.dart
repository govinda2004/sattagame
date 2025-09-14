// // ignore_for_file: deprecated_member_use, use_build_context_synchronously
//
// import 'dart:developer';
//
// import 'package:app_installer/app_installer.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_file_downloader/flutter_file_downloader.dart';
// import 'package:get/get.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// class GameDownloadScreen extends StatefulWidget {
//   final String packageName;
//   final String intent;
//   final Widget image;
//   final String version;
//   final String url;
//   const GameDownloadScreen({
//     Key? key,
//     required this.packageName,
//     required this.url,
//     required this.version,
//     required this.image,
//     required this.intent,
//   }) : super(key: key);
//
//   @override
//   State<GameDownloadScreen> createState() => _GameDownloadScreenState();
// }
//
// class _GameDownloadScreenState extends State<GameDownloadScreen> {
//   RxDouble progress = 0.0.obs;
//   RxDouble process = 0.0.obs;
//   // void downloadGame() async {
//   //   await FileDownloader.downloadFile(
//   //     url:
//   //         'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
//   //     onProgress: (fileName, progress1) {
//   //       progress.value = progress1;
//   //     },
//   //   ).then((file) async {
//   //     Permission.manageExternalStorage.request();
//   //     Permission.requestInstallPackages.request().then((value) async {
//   //       if (await Permission.requestInstallPackages.isGranted) {
//   //         if (navigator!.canPop()) {
//   //           navigator!.pop();
//   //         }
//   //         await AppInstaller.installApk(file!.path);
//   //       }
//   //     });
//   //     return null;
//   //   });
//   // }
//   void downloadGame() async {
//     try {
//       // Request permissions beforehand
//       var permissions = await [
//         Permission.manageExternalStorage,
//         Permission.requestInstallPackages,
//       ].request();
//
//       if (permissions[Permission.manageExternalStorage]?.isGranted != true ||
//           permissions[Permission.requestInstallPackages]?.isGranted != true) {
//         log("Permissions not granted.");
//         return;
//       }
//
//       log("Permissions granted. Starting file download...");
//
//       // Start file download
//       var file = await FileDownloader.downloadFile(
//         url: 'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
//         onProgress: (fileName, progress1) {
//           log("Download progress: $progress1%");
//           progress.value = progress1;
//         },
//       );
//
//       if (file != null) {
//         log("File downloaded successfully: ${file.path}");
//         // Install APK
//         if (await Permission.requestInstallPackages.isGranted) {
//           await AppInstaller.installApk(file.path);
//           log("APK installation initiated.");
//         } else {
//           log("Install packages permission not granted.");
//         }
//       } else {
//         log("File download failed or returned null.");
//       }
//     } catch (e) {
//       log("Download error: $e");
//     }
//   }
//
//   // void downloadGame() async {
//   //   try {
//   //     var file = await FileDownloader.downloadFile(
//   //       url:
//   //       'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
//   //       onProgress: (fileName, progress1) {
//   //         progress.value = progress1;
//   //       },
//   //     );
//   //
//   //     if (file != null) {
//   //       log("File downloaded successfully: ${file.path}");
//   //       // Request necessary permissions
//   //       var managePermission = await Permission.manageExternalStorage.request();
//   //       var installPermission =
//   //       await Permission.requestInstallPackages.request();
//   //
//   //       if (managePermission.isGranted && installPermission.isGranted) {
//   //         if (Get.isRegistered()) Get.back();
//   //         await AppInstaller.installApk(file.path);
//   //       } else {
//   //         log("Permissions not granted");
//   //       }
//   //     } else {
//   //       log("File download failed");
//   //     }
//   //   } catch (e) {
//   //     log("Download error: $e");
//   //   }
//   // }
//
//   @override
//   void initState() {
//     downloadGame();
//     // downloadWithDio();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Text(
//             'Downloading game',
//             style: TextStyle(fontSize: 30),
//           ),
//           const SizedBox(height: 200),
//           Obx(
//             () => Flexible(
//               child: Padding(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//                 child: LinearProgressIndicator(
//                   value: progress.value / 100,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:developer';
import 'dart:io';
import 'package:app_installer/app_installer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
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

  /// Handles the download and installation of the game APK
  void downloadGame() async {
    try {
      // Request necessary permissions
      var permissions = await [
        Permission.manageExternalStorage,
        Permission.requestInstallPackages,
      ].request();

      if (permissions[Permission.manageExternalStorage]?.isGranted != true ||
          permissions[Permission.requestInstallPackages]?.isGranted != true) {
        log("Permissions not granted.");
        return;
      }

      log("Permissions granted. Starting file download...");

      // Determine save location
      final directory = await getExternalStorageDirectory();
      if (directory == null) {
        log("Failed to get external storage directory.");
        return;
      }
      final savePath = '${directory.path}/rummy_newtone_flutter_apk.apk';

      // Check if the file already exists
      final file = File(savePath);
      if (await file.exists()) {
        log("File already exists at $savePath.");
        log("Proceeding with APK installation...");
        if (await Permission.requestInstallPackages.isGranted) {
          await AppInstaller.installApk(savePath);
          log("APK installation initiated.");
        } else {
          log("Install packages permission not granted.");
        }
        return;
      }

      // Perform download
      Dio dio = Dio();
      await dio.download(
        'https://rummy-player-kyc-docs.s3.ap-south-1.amazonaws.com/rummy_newtone_flutter_apk.apk',
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            // Update progress
            progress.value = (received / total) * 100;
            log("Download progress: ${(progress.value).toStringAsFixed(2)}%");
          }
        },
      );

      log("File downloaded successfully: $savePath");

      // Install APK
      if (await Permission.requestInstallPackages.isGranted) {
        await AppInstaller.installApk(savePath);
        log("APK installation initiated.");
      } else {
        log("Install packages permission not granted.");
      }
    } catch (e) {
      log("Download error: $e");
    }
  }

  // void downloadGame() async {
  //   try {
  //     // Request necessary permissions
  //     var permissions = await [
  //       Permission.manageExternalStorage,
  //       Permission.requestInstallPackages,
  //     ].request();
  //
  //     if (permissions[Permission.manageExternalStorage]?.isGranted != true ||
  //         permissions[Permission.requestInstallPackages]?.isGranted != true) {
  //       log("Permissions not granted.");
  //       return;
  //     }
  //
  //     log("Permissions granted. Starting file download...");
  //
  //     // Determine save location
  //     final directory = await getExternalStorageDirectory();
  //     if (directory == null) {
  //       log("Failed to get external storage directory.");
  //       return;
  //     }
  //     final savePath = '${directory.path}/game_${widget.packageName}.apk';
  //
  //     // Download file using Dio
  //     Dio dio = Dio();
  //     await dio.download(
  //       widget.url,
  //       savePath,
  //       onReceiveProgress: (received, total) {
  //         if (total != -1) {
  //           // Update progress
  //           progress.value = (received / total) * 100;
  //           log("Download progress: ${(progress.value).toStringAsFixed(2)}%");
  //         }
  //       },
  //     );
  //
  //     log("File downloaded successfully: $savePath");
  //
  //     // Install APK
  //     if (await Permission.requestInstallPackages.isGranted) {
  //       await AppInstaller.installApk(savePath);
  //       log("APK installation initiated.");
  //     } else {
  //       log("Install packages permission not granted.");
  //     }
  //   } catch (e) {
  //     log("Download error: $e");
  //   }
  // }

  @override
  void initState() {
    super.initState();
    downloadGame(); // Automatically initiate download when screen loads
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Downloading game',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 50),
          widget.image, // Display the image widget passed as a parameter
          const SizedBox(height: 50),
          Obx(
                () => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: progress.value / 100,
                    backgroundColor: Colors.grey[200],
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${progress.value.toStringAsFixed(2)}% Completed',
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
