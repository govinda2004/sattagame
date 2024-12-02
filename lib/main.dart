// ignore_for_file: invalid_use_of_protected_member

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:oktoast/oktoast.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/repository/token.dart';
import 'package:rummy/screens/navigation.dart';
import 'package:rummy/screens/splash.dart';

import 'firebase_options.dart';

FirebaseMessaging messaging = FirebaseMessaging.instance;

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Handling a background message: ${message.messageId}");
}




Future<void> main() async {
  ErrorWidget.builder = (details) {
    return Center(
      child: Text(details.exceptionAsString()),
    );
  };
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await GetStorage.init();
  if (await GetStorage().read("accessToken") != null &&
      await GetStorage().read("playerId") != null) {
    data.value["accessToken"] = await GetStorage().read("accessToken");
    data.value["playerId"] = await GetStorage().read("playerId");
  }

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  await messaging.getToken().then((value) {
    Token.sendToken(value!);
  });

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    debugPrint('Got a message whilst in the foreground!');
    debugPrint('Message data: ${message.data}');

    if (message.notification != null) {
      debugPrint(
          'Message also contained a notification: ${message.notification}');
    }
  });

  debugPrint('User granted permission: ${settings.authorizationStatus}');

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return OKToast(
      child: LoaderOverlay(
        overlayWidget:
            const Center(child: CircularProgressIndicator(color: Colors.blue)),
        overlayColor: Colors.transparent,
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Rummy',
          theme: ThemeData(
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xff660403),
              iconTheme: IconThemeData(color: Color.fromARGB(255, 125, 16, 8)),
              actionsIconTheme:
                  IconThemeData(color: Color.fromARGB(255, 125, 16, 8)),
            ),
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CupertinoPageTransitionsBuilder(),
              },
            ),
          ),
          // home: const Splash(),
          home: data.value["accessToken"] != null
              ? const Navigation(index: 2)
              : const Splash(),
        ),
      ),
    );
  }
}
