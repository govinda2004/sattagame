// ignore_for_file: invalid_use_of_visible_for_testing_member, unused_field

import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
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


// class KYC extends StatefulWidget {
//   @override
//   _KYCState createState() => _KYCState();
// }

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
        leading:IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white,)),
        title: const Text('KYC Verification',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/logo without background.png'),
          ),
        ],
      ),
      endDrawer: const Drawer(), // Replace with your drawer if needed
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KYC Document Verification',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildKYCSection('Aadhaar Card', _aadhar, 12, () => _pickImage((file) => setState(() => aadhar = file))),
              if (aadhar != null) _displayImage(aadhar!),
              const SizedBox(height: 16),
              _buildKYCSection('PAN Card', _pan, 10, () => _pickImage((file) => setState(() => pan = file)), isPanCard: true),
              if (pan != null) _displayImage(pan!),
              const SizedBox(height: 16),
              _buildKYCSection('Address Proof', null, null, () => _pickImage((file) => setState(() => address = file)), isTextField: false),
              if (address != null) _displayImage(address!),
              const SizedBox(height: 32),
              Center(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _submitKYC,
                    child: const Text(
                      'Submit',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKYCSection(String label, TextEditingController? controller, int? maxLength, Function onUploadTap,
      {bool isTextField = true, bool isPanCard = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            isTextField
                ? TextField(
              controller: controller,
              maxLength: maxLength,
              maxLengthEnforcement: MaxLengthEnforcement.enforced,
              keyboardType:
              isPanCard ? TextInputType.text : TextInputType.number,
              textCapitalization:
              isPanCard ? TextCapitalization.characters : TextCapitalization.none,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: isPanCard ? 'PAN Number' : 'Enter Number',
                counterText: '',
                suffixIcon: controller!.text.length != maxLength
                    ? const Icon(Icons.info, color: Colors.red)
                    : const Icon(Icons.check_circle, color: Colors.green),
              ),
            )
                : const SizedBox(),
            const SizedBox(height: 16),
            Container(
              alignment: Alignment.center,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  // backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => onUploadTap(),
                icon: const Icon(Icons.upload,color: Colors.orange,),
                label: const Text('Upload Document',style: TextStyle(color: Colors.orange,fontWeight: FontWeight.bold),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _displayImage(File file) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(
          file,
          height: 150,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Future<void> _pickImage(Function(File) onPicked) async {
    final picker = ImagePicker();
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 100,
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () async {
                  final pickedFile = await picker.pickImage(source: ImageSource.camera);
                  if (pickedFile != null) onPicked(File(pickedFile.path));
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.camera_alt, color: Colors.blue),
              ),
              IconButton(
                onPressed: () async {
                  final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) onPicked(File(pickedFile.path));
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.photo_library, color: Colors.green),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submitKYC() {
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
    // context.loaderOverlay.show();
    // try {
    //   log("Uploading KYC docs...");
    //   // Replace with your upload logic
    //   Future.delayed(const Duration(seconds: 2), () {
    //     context.loaderOverlay.hide();
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(content: Text('KYC Submitted Successfully!')),
    //     );
    //   });
    // } catch (e) {
    //   context.loaderOverlay.hide();
    //   log(e.toString());
    // }
  }
}

// class _KYCState extends State<KYC> {
//   final _mobile = TextEditingController(),
//       _aadhar = TextEditingController(),
//       _pan = TextEditingController();
//
//   File? aadhar, pan, address;
//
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
//       ),
//       endDrawer: const MyDrawer(),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // const Padding(
//             //   padding: EdgeInsets.all(8.0),
//             //   child: Text('Mobile Verification'),
//             // ),
//             // Padding(
//             //   padding: const EdgeInsets.all(8.0),
//             //   child: TextField(
//             //     controller: _mobile,
//             //     keyboardType: TextInputType.number,
//             //     maxLength: 10,
//             //     maxLengthEnforcement: MaxLengthEnforcement.enforced,
//             //     decoration: const InputDecoration(
//             //       border: OutlineInputBorder(),
//             //       prefixText: 'Mobile: ',
//             //       suffixIcon: Icon(Icons.edit_note),
//             //     ),
//             //   ),
//             // ),
//             const Padding(
//               padding: EdgeInsets.all(8.0),
//               child: Text('KYC Document Verification'),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[100],
//                   border: Border.all(color: Colors.black54),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Padding(
//                         padding: EdgeInsets.all(8.0),
//                         child: Text(
//                           'KYC Document',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           children: [
//                             const SizedBox(
//                               width: 100,
//                               child: TextField(
//                                 enabled: true,
//                                 readOnly: true,
//                                 decoration: InputDecoration(
//                                   border: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   hintText: 'Aadhaar Card',
//                                   hintStyle: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             Expanded(
//                               child: TextField(
//                                 controller: _aadhar,
//                                 maxLength: 12,
//                                 maxLengthEnforcement:
//                                     MaxLengthEnforcement.enforced,
//                                 keyboardType: TextInputType.number,
//                                 decoration: InputDecoration(
//                                   border: const OutlineInputBorder(),
//                                   hintText: 'Aadhaar Number',
//                                   hintStyle: const TextStyle(fontSize: 12),
//                                   counterText: '',
//                                   suffixIcon: _aadhar.text.length != 12
//                                       ? const Icon(
//                                           Icons.info,
//                                           color: Color(0xffD1251B),
//                                         )
//                                       : const SizedBox(),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: InkWell(
//                           onTap: () async {
//                             showModalBottomSheet(
//                               context: context,
//                               builder: (context) {
//                                 return Container(
//                                   height: 50,
//                                   color: Colors.white,
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.camera)
//                                               .then((value) {
//                                             setState(() {
//                                               aadhar = File(value!.path);
//                                             });
//                                             log(aadhar!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(Icons.camera),
//                                       ),
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.gallery)
//                                               .then((value) {
//                                             setState(() {
//                                               aadhar = File(value!.path);
//                                             });
//                                             log(aadhar!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(
//                                             Icons.browse_gallery_outlined),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             );
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 border: Border.all(
//                               color: Colors.black45,
//                             )),
//                             child: const Padding(
//                               padding: EdgeInsets.all(8.0),
//                               child: Center(
//                                 child: Text('Upload Aadhar Proof'),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       if (aadhar != null)
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: Image.file(
//                             File(aadhar!.path),
//                             height: 100,
//                           ),
//                         ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           children: [
//                             const SizedBox(
//                               width: 100,
//                               child: TextField(
//                                 enabled: true,
//                                 readOnly: true,
//                                 decoration: InputDecoration(
//                                   border: OutlineInputBorder(),
//                                   hintText: 'Pan Card',
//                                   hintStyle: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             Expanded(
//                               // width: 180,
//                               child: TextField(
//                                 controller: _pan,
//                                 textCapitalization:
//                                     TextCapitalization.characters,
//                                 maxLength: 10,
//                                 maxLengthEnforcement:
//                                     MaxLengthEnforcement.enforced,
//                                 decoration: InputDecoration(
//                                   border: const OutlineInputBorder(),
//                                   hintText: 'Pan Card',
//                                   hintStyle: const TextStyle(fontSize: 12),
//                                   counterText: '',
//                                   suffixIcon: _pan.text.length != 10
//                                       ? const Icon(
//                                           Icons.info,
//                                           color: Color(0xffD1251B),
//                                         )
//                                       : const SizedBox(),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: InkWell(
//                           onTap: () async {
//                             showModalBottomSheet(
//                               context: context,
//                               builder: (context) {
//                                 return Container(
//                                   height: 50,
//                                   color: Colors.white,
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.camera)
//                                               .then((value) {
//                                             setState(() {
//                                               pan = File(value!.path);
//                                             });
//                                             log(pan!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(Icons.camera),
//                                       ),
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.gallery)
//                                               .then((value) {
//                                             setState(() {
//                                               pan = File(value!.path);
//                                             });
//                                             log(pan!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(
//                                             Icons.browse_gallery_outlined),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             );
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 border: Border.all(
//                               color: Colors.black45,
//                             )),
//                             child: const Padding(
//                               padding: EdgeInsets.all(8.0),
//                               child: Center(
//                                 child: Text('Upload Pan Card'),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       if (pan != null)
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: Image.file(
//                             File(pan!.path),
//                             height: 100,
//                           ),
//                         ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: InkWell(
//                           onTap: () async {
//                             showModalBottomSheet(
//                               context: context,
//                               builder: (context) {
//                                 return Container(
//                                   height: 50,
//                                   color: Colors.white,
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.camera)
//                                               .then((value) {
//                                             setState(() {
//                                               address = File(value!.path);
//                                             });
//                                             log(address!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(Icons.camera),
//                                       ),
//                                       IconButton(
//                                         onPressed: () async {
//                                           await ImagePicker.platform
//                                               .getImageFromSource(
//                                                   source: ImageSource.gallery)
//                                               .then((value) {
//                                             setState(() {
//                                               address = File(value!.path);
//                                             });
//                                             log(address!.path.toString());
//                                           });
//                                         },
//                                         icon: const Icon(
//                                             Icons.browse_gallery_outlined),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             );
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 border: Border.all(
//                               color: Colors.black45,
//                             )),
//                             child: const Padding(
//                               padding: EdgeInsets.all(8.0),
//                               child: Center(
//                                 child: Text('Upload Address Proof'),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       if (address != null)
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: Image.file(
//                             File(address!.path),
//                             height: 100,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             Center(
//               child: CustomButton(
//                 text: 'Submit',
//                 onPress: () {
//                   context.loaderOverlay.show();
//                   try {
//                     log("uploading docs");
//                     Documents.uploadDocs(
//                       aadhar1: aadhar?.readAsBytesSync(),
//                       aadhar2: aadhar?.readAsBytesSync(),
//                       pan: pan?.readAsBytesSync(),
//                       addressProof: address?.readAsBytesSync(),
//                       aadharNumber: _aadhar.text,
//                       panNumber: _pan.text,
//                     );
//                   } on Exception catch (e) {
//                     context.loaderOverlay.hide();
//                     log(e.toString());
//                   }
//                   context.loaderOverlay.hide();
//                 },
//                 size: const Size(200, 50),
//                 needShadow: true,
//               ),
//             ),
//           ],
//         ),
//       ),
//       // bottomNavigationBar: CustomBottomNavigation(
//       //   index: 2,
//       //   myKey: _scaffoldKey,
//       // ),
//     );
//   }
// }
