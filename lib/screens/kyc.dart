// ignore_for_file: invalid_use_of_visible_for_testing_member, unused_field

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/custom/my_drawer.dart';
import 'package:rummy/repository/documents.dart';

class KYC extends StatefulWidget {
  const KYC({super.key});

  @override
  State<KYC> createState() => _KYCState();
}

class _KYCState extends State<KYC> {
  final _mobile = TextEditingController(),
      _aadhar = TextEditingController(),
      _pan = TextEditingController();

  File? aadhar, pan, address;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo without background.png'),
        ),
      ),
      endDrawer: const MyDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const Padding(
            //   padding: EdgeInsets.all(8.0),
            //   child: Text('Mobile Verification'),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: TextField(
            //     controller: _mobile,
            //     keyboardType: TextInputType.number,
            //     maxLength: 10,
            //     maxLengthEnforcement: MaxLengthEnforcement.enforced,
            //     decoration: const InputDecoration(
            //       border: OutlineInputBorder(),
            //       prefixText: 'Mobile: ',
            //       suffixIcon: Icon(Icons.edit_note),
            //     ),
            //   ),
            // ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('KYC Document Verification'),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  border: Border.all(color: Colors.black54),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'KYC Document',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 100,
                              child: TextField(
                                enabled: true,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.black,
                                    ),
                                  ),
                                  hintText: 'Aadhaar Card',
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: TextField(
                                controller: _aadhar,
                                maxLength: 12,
                                maxLengthEnforcement:
                                    MaxLengthEnforcement.enforced,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  hintText: 'Aadhaar Number',
                                  hintStyle: const TextStyle(fontSize: 12),
                                  counterText: '',
                                  suffixIcon: _aadhar.text.length != 12
                                      ? const Icon(
                                          Icons.info,
                                          color: Color(0xffD1251B),
                                        )
                                      : const SizedBox(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return Container(
                                  height: 50,
                                  color: Colors.white,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.camera)
                                              .then((value) {
                                            setState(() {
                                              aadhar = File(value!.path);
                                            });
                                            log(aadhar!.path.toString());
                                          });
                                        },
                                        icon: const Icon(Icons.camera),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.gallery)
                                              .then((value) {
                                            setState(() {
                                              aadhar = File(value!.path);
                                            });
                                            log(aadhar!.path.toString());
                                          });
                                        },
                                        icon: const Icon(
                                            Icons.browse_gallery_outlined),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                              color: Colors.black45,
                            )),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(
                                child: Text('Upload Aadhar Proof'),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (aadhar != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.file(
                            File(aadhar!.path),
                            height: 100,
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 100,
                              child: TextField(
                                enabled: true,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  hintText: 'Pan Card',
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              // width: 180,
                              child: TextField(
                                controller: _pan,
                                textCapitalization:
                                    TextCapitalization.characters,
                                maxLength: 10,
                                maxLengthEnforcement:
                                    MaxLengthEnforcement.enforced,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  hintText: 'Pan Card',
                                  hintStyle: const TextStyle(fontSize: 12),
                                  counterText: '',
                                  suffixIcon: _pan.text.length != 10
                                      ? const Icon(
                                          Icons.info,
                                          color: Color(0xffD1251B),
                                        )
                                      : const SizedBox(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return Container(
                                  height: 50,
                                  color: Colors.white,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.camera)
                                              .then((value) {
                                            setState(() {
                                              pan = File(value!.path);
                                            });
                                            log(pan!.path.toString());
                                          });
                                        },
                                        icon: const Icon(Icons.camera),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.gallery)
                                              .then((value) {
                                            setState(() {
                                              pan = File(value!.path);
                                            });
                                            log(pan!.path.toString());
                                          });
                                        },
                                        icon: const Icon(
                                            Icons.browse_gallery_outlined),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                              color: Colors.black45,
                            )),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(
                                child: Text('Upload Pan Card'),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (pan != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.file(
                            File(pan!.path),
                            height: 100,
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return Container(
                                  height: 50,
                                  color: Colors.white,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.camera)
                                              .then((value) {
                                            setState(() {
                                              address = File(value!.path);
                                            });
                                            log(address!.path.toString());
                                          });
                                        },
                                        icon: const Icon(Icons.camera),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          await ImagePicker.platform
                                              .getImageFromSource(
                                                  source: ImageSource.gallery)
                                              .then((value) {
                                            setState(() {
                                              address = File(value!.path);
                                            });
                                            log(address!.path.toString());
                                          });
                                        },
                                        icon: const Icon(
                                            Icons.browse_gallery_outlined),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                              color: Colors.black45,
                            )),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(
                                child: Text('Upload Address Proof'),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (address != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.file(
                            File(address!.path),
                            height: 100,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: CustomButton(
                text: 'Submit',
                onPress: () {
                  context.loaderOverlay.show();
                  try {
                    log("uploading docs");
                    Documents.uploadDocs(
                      aadhar1: aadhar?.readAsBytesSync(),
                      aadhar2: aadhar?.readAsBytesSync(),
                      pan: pan?.readAsBytesSync(),
                      addressProof: address?.readAsBytesSync(),
                      aadharNumber: _aadhar.text,
                      panNumber: _pan.text,
                    );
                  } on Exception catch (e) {
                    context.loaderOverlay.hide();
                    log(e.toString());
                  }
                  context.loaderOverlay.hide();
                },
                size: const Size(200, 50),
                needShadow: true,
              ),
            ),
          ],
        ),
      ),
      // bottomNavigationBar: CustomBottomNavigation(
      //   index: 2,
      //   myKey: _scaffoldKey,
      // ),
    );
  }
}
