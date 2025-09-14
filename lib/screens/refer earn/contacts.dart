// ignore_for_file: invalid_use_of_protected_member

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_sms/flutter_sms.dart';
import 'package:get/get.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/screens/bottom_navigation.dart';

import '../addcash.dart';

class Contacts extends StatefulWidget {
  const Contacts({super.key});

  @override
  State<Contacts> createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  RxList contacts = [].obs;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  RxBool isLoaded = false.obs;

  Future getContacts() async {
    if (await FlutterContacts.requestPermission()) {
      contacts.value = await FlutterContacts.getContacts();
    }
    contacts.value = await FlutterContacts.getContacts();
  }

  @override
  void initState() {
    getContacts().then((value) {
      isLoaded.value = true;
    });
    super.initState();
  }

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
      body: Obx(
        () => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.contact_page,
                    color: Colors.red.shade900,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Invite',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.red.shade900,
            ),
            Expanded(
              child: isLoaded.value == true
                  ? ListView.separated(
                      itemBuilder: (context, index) {
                        Contact contact = contacts.value[index] as Contact;
                        log(contact.toString());
                        return ListTile(
                          title: Text(contact.displayName),
                          trailing: CustomButton(
                            text: 'Invite',
                            onPress: () async {
                              // await FlutterSmsPlugin().launchSms(
                              //   contact.phones[0].toString(),
                              //   'some body',
                              // );
                              try {
                                await sendSMS(
                                  message: 'some body',
                                  recipients: [contact.phones[index].toString()],
                                );
                              } catch (e) {
                                log('Failed to send SMS: $e');
                              }
                            },
                            size: const Size(100, 30),
                            needShadow: false,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const Divider();
                      },
                      itemCount: contacts.value.length,
                    )
                  : Center(
                      child: CircularProgressIndicator(
                        color: Colors.red.shade900,
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigation(
        index: 2,
        myKey: _scaffoldKey,
      ),
    );
  }
}
