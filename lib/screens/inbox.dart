// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:rummy/repository/notification.dart';

import 'bottom_navigation.dart';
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
        key: _scaffoldKey,
        appBar: AppBar(
          // backgroundColor: Colors.red.shade900,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/logo without background.png'),
          ),
          title: const Text(
            'Inbox',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.yellowAccent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Transactional'),
              Tab(text: 'Promotional'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _notificationList('All'),
            _notificationList('Transactional'),
            _notificationList('Promotional'),
          ],
        ),
        bottomNavigationBar: CustomBottomNavigation(
          index: 2,
          myKey: _scaffoldKey,
        ),
      ),
    );
  }

  Widget _notificationList(String type) {
    final notifications = [
      {
        'title': 'New Promo Available!',
        'body': 'Check out our latest offers now.',
        'date': '2024-06-12',
        'type': 'Promotional',
        'isRead': false,
      },
      {
        'title': 'Transaction Successful',
        'body': 'Your payment of Rs. 1500 was successful.',
        'date': '2024-06-11',
        'type': 'Transactional',
        'isRead': true,
      },
      // Add more fake notifications here
    ];

    // Filter notifications based on type
    final filteredNotifications = type == 'All'
        ? notifications
        : notifications.where((n) => n['type'] == type).toList();

    return filteredNotifications.isNotEmpty
        ? ListView.builder(
      itemCount: filteredNotifications.length,
      itemBuilder: (context, index) {
        final notification = filteredNotifications[index];
        return _notificationCard(notification);
      },
    )
        : _emptyState();
  }

  Widget _notificationCard(Map<String, dynamic> notification) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(
          notification['type'] == 'Promotional'
              ? Icons.campaign
              : Icons.check_circle_outline,
          color: notification['type'] == 'Promotional'
              ? Colors.orangeAccent
              : Colors.green,
        ),
        title: Text(
          notification['title'],
          style: TextStyle(
            fontSize: 16,
            fontWeight: notification['isRead'] ? FontWeight.w400 : FontWeight.bold,
          ),
        ),
        subtitle: Text(
          notification['body'],
          style: const TextStyle(color: Colors.black54),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              notification['date'],
              style: const TextStyle(fontSize: 12, color: Colors.black38),
            ),
            if (!notification['isRead'])
              const Icon(Icons.circle, color: Colors.blue, size: 10),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.mail_outline, size: 100, color: Colors.red.shade300),
          const SizedBox(height: 16),
          const Text(
            'No Notifications Yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'You don’t have any notifications at the moment.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
// class Inbox extends StatefulWidget {
//   const Inbox({super.key});
//
//   @override
//   State<Inbox> createState() => _InboxState();
// }
//
// class _InboxState extends State<Inbox> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//
//   @override
//   void initState() {
//     super.initState();
//     Notifications().getAllNotification();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           leading: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Image.asset('assets/logo without background.png'),
//           ),
//           title: const Text(
//             'Inbox',
//             style: TextStyle(color: Colors.white),
//           ),
//           centerTitle: true,
//           bottom: const TabBar(
//             indicatorColor: Color(0xff660403),
//             tabs: [
//               Tab(
//                 text: 'All',
//               ),
//               Tab(
//                 text: 'Transactional',
//               ),
//               Tab(
//                 text: 'Promotional',
//               ),
//             ],
//           ),
//         ),
//         body: notifications.value['notifications'] != null
//             ? ListView.builder(
//                 itemCount: notifications.value['notifications'].length,
//                 itemBuilder: (context, index) {
//                   return ListTile(
//                     title: Text(
//                       notifications.value['notifications'][index]['title'],
//                     ),
//                   );
//                 },
//               )
//             : const SizedBox(),
//         // bottomNavigationBar: CustomBottomNavigation(
//         //   index: 2,
//         //   myKey: _scaffoldKey,
//         // ),
//       ),
//     );
//   }
// }
