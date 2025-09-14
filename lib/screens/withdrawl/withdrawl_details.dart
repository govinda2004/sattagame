import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';
class WithdrawalDetails extends StatefulWidget {
  const WithdrawalDetails({super.key});

  @override
  State<WithdrawalDetails> createState() => _WithdrawalDetailsState();
}

class _WithdrawalDetailsState extends State<WithdrawalDetails> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo without background.png'),
        ),
        centerTitle: true,
        actions: [
          _customButton(
            text: 'Add Cash',
            icon: Icons.add_circle_outline,
            onPressed: () {
              // Add Cash Navigation
            },
          ),
        ],
        title: const Column(
          children: [
            Text(
              'Chips',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 10,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '9750',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(width: 5),
                Icon(
                  Icons.refresh_outlined,
                  color: Colors.green,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _sectionHeader(),
          Divider(color: Colors.red.shade900),
          _withdrawalBalanceHeader(),
          Expanded(
            child: ListView.builder(
              itemCount: 5, // Dynamic count
              itemBuilder: (context, index) {
                return const WithdrawalCard();
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }

  Widget _sectionHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(LineIcons.moneyBill, color: Colors.red.shade900),
          const SizedBox(width: 8),
          Text(
            'Withdrawal Details',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.red.shade900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _withdrawalBalanceHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your withdrawal balance: Rs. 0',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Withdrawal List',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            icon: const Icon(Icons.filter_alt_outlined),
            itemBuilder: (context) => [
              _popupMenuItem('None'),
              _popupMenuItem('Fulfilled'),
              _popupMenuItem('In Progress'),
              _popupMenuItem('Pending'),
              _popupMenuItem('Denied'),
              _popupMenuItem('Under Verification'),
              _popupMenuItem('Cancelled By Me'),
            ],
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _popupMenuItem(String value) {
    return PopupMenuItem(
      value: value,
      child: Text(value),
    );
  }

  Widget _customButton({required String text, required IconData icon, required VoidCallback onPressed}) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      icon: Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }

}

class WithdrawalCard extends StatelessWidget {
  const WithdrawalCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _cardText(title: 'Withdrawal ID', value: '75612312'),
                _cardText(title: 'Request Time', value: '27 December'),
                _cardText(title: 'Amount', value: 'Rs. 1500'),
                _cardText(
                  title: 'Status',
                  value: 'FULFILLED',
                  valueColor: Colors.green,
                ),
              ],
            ),
            const Icon(Icons.check_circle, color: Colors.green, size: 30),
          ],
        ),
      ),
    );
  }
}

class _cardText extends StatelessWidget {
  final String title;
  final String value;
  final Color? valueColor;

  const _cardText({required this.title, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text(
            '$title:',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
// class WithdrawalDetails extends StatefulWidget {
//   const WithdrawalDetails({super.key});
//
//   @override
//   State<WithdrawalDetails> createState() => _WithdrawalDetailsState();
// }
//
// class _WithdrawalDetailsState extends State<WithdrawalDetails> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.asset('assets/logo without background.png'),
//         ),
//         centerTitle: true,
//         actions: [
//           CustomButton(
//             text: 'Add Cash',
//             icon: 'assets/Asset 14.svg',
//             onPress: () {
//               Get.to(() => const AddCash());
//             },
//             size: const Size(110, 45),
//             needShadow: false,
//           ),
//         ],
//         title: const Column(
//           children: [
//             Text(
//               'Chips',
//               style: TextStyle(
//                 color: Colors.white54,
//                 fontSize: 10,
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   '9750',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15,
//                   ),
//                 ),
//                 Icon(
//                   Icons.refresh_outlined,
//                   color: Colors.green,
//                   size: 20,
//                 ),
//               ],
//             ),
//           ],
//         ),
//         iconTheme: const IconThemeData(
//           color: Color.fromARGB(255, 125, 16, 8),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Icon(
//                   LineIcons.moneyBill,
//                   color: Colors.red.shade900,
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   'Withdrawal Details',
//                   style: TextStyle(
//                     color: Colors.red.shade900,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Divider(color: Colors.red.shade900),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Your withdrawal balance Rs. 0',
//                       style: TextStyle(
//                         fontSize: 10,
//                       ),
//                     ),
//                     Text(
//                       'Withdrawal List',
//                       style: TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 PopupMenuButton<String>(
//                   position: PopupMenuPosition.under,
//                   itemBuilder: (context) {
//                     return [
//                       const PopupMenuItem(
//                         value: 'None',
//                         child: Text('None'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'Fulfilled',
//                         child: Text('Fulfilled'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'In Progress',
//                         child: Text('In Progress'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'Pending',
//                         child: Text('Pending'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'Denied',
//                         child: Text('Denied'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'Under Verification',
//                         child: Text('Under Verification'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'Cancelled By Me',
//                         child: Text('Cancelled By Me'),
//                       ),
//                     ];
//                   },
//                   child: const Icon(Icons.filter_alt),
//                 ),
//               ],
//             ),
//           ),
//           // Expanded(
//           //   child: ListView.builder(
//           //     itemCount: 0,
//           //     itemBuilder: (context, index) {
//           //       return const WithdrawalCard();
//           //     },
//           //   ),
//           // ),
//           const SizedBox(
//             height: 300,
//           ),
//           const Center(
//             child: Text('Nothing here...'),
//           ),
//         ],
//       ),
//       bottomNavigationBar: CustomBottomNavigation(
//         index: 2,
//         myKey: _scaffoldKey,
//       ),
//     );
//   }
// }
//
// class WithdrawalCard extends StatelessWidget {
//   const WithdrawalCard({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.black38),
//           borderRadius: BorderRadius.circular(5),
//         ),
//         child: const Padding(
//           padding: EdgeInsets.all(8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Column(
//                 children: [
//                   DefaultTextStyle(
//                     style: TextStyle(
//                       color: Colors.black54,
//                       fontSize: 12,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('Withdrawl Id'),
//                         Text('Request Time'),
//                         Text('Amount'),
//                         Text('Status'),
//                         Text('Reason'),
//                         Text('Action'),
//                         Text('Transfer Via'),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 50),
//               Column(
//                 children: [
//                   DefaultTextStyle(
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 12,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(':   75612312'),
//                         Text(':   27 December'),
//                         Text(':   Rs. 1500'),
//                         Text(
//                           ':   FULFILLED',
//                           style: TextStyle(color: Colors.green),
//                         ),
//                         Text(':   '),
//                         Text(':   -'),
//                         Text(':   Transfer Via'),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
