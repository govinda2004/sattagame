// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:rummy/repository/notification.dart';

class Inbox extends StatefulWidget {
  const Inbox({super.key});

  @override
  State<Inbox> createState() => _InboxState();
}

class _InboxState extends State<Inbox> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    Notifications().getAllNotification();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/logo without background.png'),
          ),
          title: const Text(
            'Inbox',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Color(0xff660403),
            tabs: [
              Tab(
                text: 'All',
              ),
              Tab(
                text: 'Transactional',
              ),
              Tab(
                text: 'Promotional',
              ),
            ],
          ),
        ),
        body: notifications.value['notifications'] != null
            ? ListView.builder(
                itemCount: notifications.value['notifications'].length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      notifications.value['notifications'][index]['title'],
                    ),
                  );
                },
              )
            : const SizedBox(),
        // bottomNavigationBar: CustomBottomNavigation(
        //   index: 2,
        //   myKey: _scaffoldKey,
        // ),
      ),
    );
  }
}
