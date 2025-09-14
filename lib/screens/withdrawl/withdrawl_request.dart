import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:rummy/custom/custom_textfield.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:rummy/repository/withdraw.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../../custom/custom_elevated_button.dart';
import '../addcash.dart';
import 'package:flutter/material.dart';
class RequestWithdrawal extends StatefulWidget {
  const RequestWithdrawal({Key? key}) : super(key: key);

  @override
  State<RequestWithdrawal> createState() => _RequestWithdrawalState();
}

class _RequestWithdrawalState extends State<RequestWithdrawal> {

  final _controller = TextEditingController(),
      _bank = TextEditingController(),
      _ifsc = TextEditingController(),
      _name = TextEditingController(),
      _amount = TextEditingController();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
int tabindex = 0;
int taboptionindex = 0;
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
          CustomButton(
            text: 'Add Cash',
            icon: 'assets/Asset 14.svg',
            onPress: () {
              Get.to(() => const AddCash());
            },
            size: const Size(110, 45),
            needShadow: false,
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
                Icon(
                  Icons.refresh_outlined,
                  color: Colors.green,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 125, 16, 8),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('Request Withdrawal', Icons.money_rounded),
              _buildProgressIndicator(),
              _buildSubtitle(),
              _buildInputField(_amount, 'Amount', Icons.money, TextInputType.number),
              const SizedBox(height: 16),
              Row(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            tabindex = 0; // Switch to Login
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 43, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(0),
                              bottomLeft: Radius.circular(0),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3), // Shadow color
                                spreadRadius: 2,                    // Spread radius
                                blurRadius: 5,                      // Blur radius
                                offset: Offset(0, 3),               // Shadow offset
                              ),
                            ],
                            color: tabindex == 0 ? Color.fromARGB(255, 125, 16, 8) : Colors.grey[200],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Bank Transfer",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: tabindex == 0 ?  Colors.white : Colors.orange,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            tabindex = 1; // Switch to Register
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 43.0, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(0),
                              bottomRight: Radius.circular(0),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3), // Shadow color
                                spreadRadius: 2,                    // Spread radius
                                blurRadius: 5,                      // Blur radius
                                offset: Offset(0, 3),               // Shadow offset
                              ),
                            ],
                            color: tabindex == 1 ? Color.fromARGB(255, 125, 16, 8) : Colors.grey[200],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "UPI Transfer",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: tabindex == 1 ? Colors.white : Colors.orange,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // _buildTransferOption('Bank Transfer', true),
                  // _buildTransferOption('UPI Transfer', false),
                ],
              ),
              const SizedBox(height: 20),
              if(tabindex == 0)...[
                _buildCard('Bank Account Details',
                    [
                      _buildInputField(_controller, 'Account Name', Icons.person_outline, TextInputType.name),
                      _buildInputField(_bank, 'Account Number', Icons.account_balance, TextInputType.number),
                      _buildInputField(_ifsc, 'IFSC Code', Icons.code, TextInputType.text),
                      _buildInputField(_name, 'Bank Name', Icons.apartment, TextInputType.text),
                    ]),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Withdraw.withdrawById(
                        id: data['playerId'],
                        body: {
                          "amount": _amount.text,
                          "accountNo": _bank.text,
                          "accountName": _controller.text,
                          "ifscCode": _ifsc.text,
                          "bankName": _name.text,
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade900,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Verify And Proceed',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                    ),
                  ),
                ),   
              ]else ...[
                const SizedBox(height: 10),
                _buildOptionTile(
                  title: 'Paytm',
                  assetPath: 'assets/paytm_logo.png',
                  onTap: () {
                    setState(() {
                      taboptionindex = 1;
                    });
                  },
                  imageHeight: 50, // Custom height
                  imageWidth: 65,  // Custom width
                ),
                if (taboptionindex == 1)...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: TextField(
                      // controller: _controllers[title],
                      decoration: InputDecoration(
                        labelText: 'Enter UPI ID',
                        hintText: 'example@upi',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.account_balance_wallet),
                      ),
                    ),
                  ),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Verify And Proceed',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                      ),
                    ),
                  ),
                ],


                const SizedBox(height: 10),
                _buildOptionTile(
                  title: 'PhonePe',
                  assetPath: 'assets/PhonePe_Logo.png',
                  onTap: () {
                    setState(() {
                      taboptionindex = 2;
                    });
                  },
                  imageHeight: 70,
                  imageWidth: 110,
                ),
                  if (taboptionindex == 2)...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: TextField(
                        // controller: _controllers[title],
                        decoration: InputDecoration(
                          labelText: 'Enter UPI ID',
                          hintText: 'example@upi',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: const Icon(Icons.account_balance_wallet),
                        ),
                      ),
                    ),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Verify And Proceed',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                const SizedBox(height: 10),
                _buildOptionTile(
                  title: 'Google Pay',
                  assetPath: 'assets/google_pe.png',
                  onTap: () {
                    setState(() {
                      taboptionindex = 3;
                    });
                  },
                  imageHeight: 50,
                  imageWidth: 60,
                ),
                  if (taboptionindex == 3)...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: TextField(
                        // controller: _controllers[title],
                        decoration: InputDecoration(
                          labelText: 'Enter UPI ID',
                          hintText: 'example@upi',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: const Icon(Icons.account_balance_wallet),
                        ),
                      ),
                    ),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Verify And Proceed',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                const SizedBox(height: 10),
                _buildOptionTile(
                  title: 'BHIM',
                  assetPath: 'assets/bhim.png',
                  onTap: () {
                    setState(() {
                      taboptionindex = 4;
                    });
                  },
                  imageHeight: 60, // Example different size
                  imageWidth: 70,
                ),
                  if (taboptionindex == 4)...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: TextField(
                        // controller: _controllers[title],
                        decoration: InputDecoration(
                          labelText: 'Enter UPI ID',
                          hintText: 'example@upi',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: const Icon(Icons.account_balance_wallet),
                        ),
                      ),
                    ),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Verify And Proceed',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
              ]
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),    );
  }
  Widget _buildOptionTile({
    required String title,
    required String assetPath, // Path to custom logo asset
    required VoidCallback onTap,
    double imageHeight = 45, // Default height
    double imageWidth = 120, // Default width
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        elevation: 5,
        shadowColor: Colors.grey.shade300,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.orange, Colors.red.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                onTap: onTap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                leading: Image.asset(
                  assetPath,
                  height: imageHeight,
                  width: imageWidth,
                  fit: BoxFit.contain,
                ),
                trailing: const Icon(
                  Icons.expand_more_rounded,
                  color: Colors.white,
                  size: 35,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              ),
            ],
          )
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.red.shade900, size: 24),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: Colors.red.shade900,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStepCircle('1', true),
        Expanded(
          child: Divider(color: Colors.black, thickness: 1, indent: 10, endIndent: 10),
        ),
        _buildStepCircle('2', false),
      ],
    );
  }

  Widget _buildStepCircle(String step, bool isActive) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: isActive ? Colors.green : Colors.grey,
      child: Text(
        step,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Your withdrawal balance: Rs. 50.47',
            style: TextStyle(fontSize: 12),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Know More',
              style: TextStyle(
                color: Colors.red.shade900,
                fontSize: 12,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title, List<Widget> children) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 5),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(5)
              ),
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.white),textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(
      TextEditingController controller, String hint, IconData icon, TextInputType type) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        height: 45, // Reduce height here
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3), // Shadow color
              spreadRadius: 2,                    // Spread radius
              blurRadius: 5,                      // Blur radius
              offset: Offset(0, 3),               // Shadow offset
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12), // Internal padding
          child: TextField(
            controller: controller,
            keyboardType: type,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: Colors.red.shade900),
              labelText: hint,
              labelStyle: TextStyle(color: Colors.red.shade900),
              border: InputBorder.none, // Remove default border
            ),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

