import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/repository/authentication.dart';
import 'package:intl/intl.dart';

class PersonalDetails extends StatefulWidget {
  const PersonalDetails({super.key});

  @override
  State<PersonalDetails> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetails> {
  bool check1 = false,
      check2 = false;
  String? selectedGender;
  String? dobError;
  var fname = TextEditingController(),
      mname = TextEditingController(),
      lname = TextEditingController(),
      dob = TextEditingController(),
      gender = TextEditingController(),
      address1 = TextEditingController(),
      address2 = TextEditingController(),
      city = TextEditingController(),
      state = TextEditingController(),
      pincode = TextEditingController();

  @override
  void initState() {
    super.initState();
    fname = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['firstName'] ?? ''));
    lname = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['lastName'] ?? ''));
    address1 = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['addressLineOne'] ?? ""));
    dob = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['birthday'] ?? ""));
    gender = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['gender'] ?? ""));
    address2 = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['addressLineTwo'] ?? ""));
    pincode = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['pincode'] ?? ""));
    state = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['state'] ?? ""));
    city = TextEditingController.fromValue(
        TextEditingValue(text: playerData["player"]['city'] ?? ""));
    selectedGender = gender.text.toString();
    setState(() {});
  }
  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != DateTime.now()) {
      final DateTime today = DateTime.now();
      final int age = today.year - picked.year -
          ((today.month < picked.month || (today.month == picked.month && today.day < picked.day)) ? 1 : 0);

      if (age < 18) {
        setState(() {
          dobError = "You must be at least 18 years old.";
          dob.text = "";
        });
      } else {
        setState(() {
          dobError = null;
          dob.text = DateFormat('yyyy-MM-dd').format(picked);
        });
      }
    }
  }
  @override
  void dispose() {
    dob.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              buildInputSection(
                context: context,
                title: 'First Name',
                controller: fname,
                hint: 'First Name*',
                checkValue: check1,
                onCheckChange: (val) {
                  setState(() {
                    check1 = val!;
                  });
                },
                checkLabel: 'No First Name',
              ),
              buildInputSection(
                context: context,
                title: 'Middle Name',
                controller: mname,
                hint: 'Middle Name',
                // optionalLabel: 'Optional',
              ),
              buildInputSection(
                context: context,
                title: 'Last Name',
                controller: lname,
                hint: 'Last Name*',
                checkValue: check2,
                onCheckChange: (val) {
                  setState(() {
                    check2 = val!;
                  });
                },
                checkLabel: 'No Last Name',
              ),
              // buildDateAndGender(context),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date of Birth Field
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Date of Birth",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 5,),
                            InkWell(
                              onTap: (){
                                showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text("Age Requirement"),
                                    content: const Text(
                                        "You must be at least 18 years old to register."),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        child: const Text("OK"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                                child: Icon(Icons.info, size: 18, color: Color.fromARGB(255, 125, 16, 8))),                            // const SizedBox(width: 5),
                            // IconButton(
                            //   icon: const Icon(Icons.info, size: 18, color: Color.fromARGB(255, 125, 16, 8)),
                            //   onPressed: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (ctx) => AlertDialog(
                            //         title: const Text("Age Requirement"),
                            //         content: const Text(
                            //             "You must be at least 18 years old to register."),
                            //         actions: [
                            //           TextButton(
                            //             onPressed: () => Navigator.pop(ctx),
                            //             child: const Text("OK"),
                            //           ),
                            //         ],
                            //       ),
                            //     );
                            //   },
                            // ),
                          ],
                        ),

                        const SizedBox(height: 5),
                        GestureDetector(
                          onTap: () => _selectDate(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    dob.text.isEmpty
                                        ? "Select DOB"
                                        : dob.text,
                                    style: const TextStyle(fontSize: 14, color: Colors.black),
                                  ),
                                ),
                                const Icon(Icons.calendar_today, size: 18, color: Colors.orange),
                              ],
                            ),
                          ),
                        ),
                        if (dobError != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              dobError!,
                              style: const TextStyle(fontSize: 12, color: Colors.red),
                            ),
                          ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Gender Field
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Select Gender",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: DropdownButton<String>(
                            value: selectedGender,
                            isExpanded: true,
                            hint: const Text("Select Gender"),
                            underline: const SizedBox(),
                            items: ["Male", "Female", "Other"]
                                .map((gender) => DropdownMenuItem(
                              value: gender,
                              child: Text(gender),
                            ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedGender = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // const SizedBox(height: 10),
              buildAddressSection('Address Line 1', address1, 'Address Line 1'),
              buildAddressSection('Address Line 2', address2, 'Address Line 2'),
              const SizedBox(height: 10),
              buildCityAndStateSection(context),
              // buildAddressSection('Enter Pincode', pincode, 'Pincode'),
              buildAddressSection('Enter Pincode', pincode, 'Enter Pincode',
                  isPincode: true),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Auth().updateDetails(
                      body: {
                        "firstName": fname.text,
                        "lastName": lname.text,
                        "email": playerData["player"]['email'] ?? "",
                        "phone": playerData["player"]['phone'] ?? "",
                        "gender": gender.text,
                        "birthday": playerData["player"]['birthday'] ?? "",
                        "addressLineOne": address1.text,
                        "addressLineTwo": address2.text,
                        "city": city.text,
                        "state": state.text,
                        "pincode": pincode.text,
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    backgroundColor: Colors.orange
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildInputSection({
    required BuildContext context,
    required String title,
    required TextEditingController controller,
    required String hint,
    bool? checkValue,
    void Function(bool?)? onCheckChange,
    String? checkLabel,
    String? optionalLabel,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            if(title == "Middle Name")...[
              SizedBox(width: 10,),
              Text(
                "(Optional)",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ]
          ],
        ),

        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: TextField(
                  controller: controller,
                  cursorColor: const Color.fromARGB(255, 128, 21, 14),
                  decoration: InputDecoration(
                    hintText: hint,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
            ),
            if (onCheckChange != null && checkLabel != null) ...[
              const SizedBox(width: 10),
              Checkbox(
                value: checkValue,
                activeColor: Colors.red,
                onChanged: onCheckChange,
              ),
              Text(
                checkLabel,
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ],
            if (optionalLabel != null)
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  optionalLabel,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget buildAddressSection(String title, TextEditingController controller,
      String hint, {bool isPincode = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            cursorColor: Colors.red,
            keyboardType:
            isPincode ? TextInputType.number : TextInputType.text,
            inputFormatters: isPincode
                ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ]
                : [],
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget buildCityAndStateSection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: buildAddressSection('Select City', city, 'City*'),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: buildAddressSection('Select State', state, 'State*'),
        ),
      ],
    );
  }
}









//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'First Name',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             Row(
//               children: [
//                 SizedBox(
//                   height: 30,
//                   width: 150,
//                   child: TextField(
//                     controller: fname,
//                     cursorColor: Colors.red,
//                     decoration: InputDecoration(
//                       hintText: 'First Name*',
//                       focusedBorder: const UnderlineInputBorder().copyWith(
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 128, 21, 14),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const Spacer(),
//                 Checkbox(
//                   value: check1,
//                   activeColor: Colors.red,
//                   onChanged: (bool? val) {
//                     setState(() {
//                       check1 = val!;
//                     });
//                   },
//                 ),
//                 const Text(
//                   'No First Name',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//             const Text(
//               'Middle Name',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             Row(
//               children: [
//                 SizedBox(
//                   height: 30,
//                   width: 150,
//                   child: TextField(
//                     controller: mname,
//                     cursorColor: Colors.red,
//                     decoration: InputDecoration(
//                       hintText: 'Middle Name',
//                       focusedBorder: const UnderlineInputBorder().copyWith(
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 128, 21, 14),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const Text(
//                   'Optional',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//             const Text(
//               'Last Name',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             Row(
//               children: [
//                 SizedBox(
//                   height: 30,
//                   width: 150,
//                   child: TextField(
//                     controller: lname,
//                     cursorColor: Colors.red,
//                     decoration: InputDecoration(
//                       hintText: 'Last Name*',
//                       focusedBorder: const UnderlineInputBorder().copyWith(
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 128, 21, 14),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const Spacer(),
//                 Checkbox(
//                   value: check2,
//                   activeColor: Colors.red,
//                   onChanged: (bool? val) {
//                     setState(() {
//                       check2 = val!;
//                     });
//                   },
//                 ),
//                 const Text(
//                   'No Last Name',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Date of Birth',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 30,
//                       width: 150,
//                       child: TextField(
//                         controller: dob,
//                         cursorColor: Colors.red,
//                         readOnly: true,
//                         enabled: true,
//                         onTap: () {
//                           showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(1950),
//                             lastDate: DateTime.now(),
//                           ).then((value) {
//                             setState(() {
//                               dob = TextEditingController.fromValue(
//                                 TextEditingValue(
//                                     text:
//                                         "${value!.day}-${value.month}-${value.year}"),
//                               );
//                             });
//                           });
//                         },
//                         decoration: InputDecoration(
//                           hintText: 'Date of Birth',
//                           focusedBorder: const UnderlineInputBorder().copyWith(
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 128, 21, 14),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 5),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Select Gender',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 30,
//                       width: 150,
//                       child: TextField(
//                         controller: gender,
//                         cursorColor: Colors.red,
//                         decoration: InputDecoration(
//                           hintText: 'Gender',
//                           focusedBorder: const UnderlineInputBorder().copyWith(
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 128, 21, 14),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const Text(
//               'Address line 1',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(
//               height: 30,
//               child: TextField(
//                 controller: address1,
//                 cursorColor: Colors.red,
//                 decoration: InputDecoration(
//                   hintText: 'Address Line 1',
//                   focusedBorder: const UnderlineInputBorder().copyWith(
//                     borderSide: const BorderSide(
//                       color: Color.fromARGB(255, 128, 21, 14),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const Text(
//               'Address line 2',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(
//               height: 30,
//               child: TextField(
//                 controller: address2,
//                 cursorColor: Colors.red,
//                 decoration: InputDecoration(
//                   hintText: 'Address line 2',
//                   focusedBorder: const UnderlineInputBorder().copyWith(
//                     borderSide: const BorderSide(
//                       color: Color.fromARGB(255, 128, 21, 14),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Row(
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Select City',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 30,
//                       width: 150,
//                       child: TextField(
//                         controller: city,
//                         cursorColor: Colors.red,
//                         decoration: InputDecoration(
//                           hintText: 'City*',
//                           focusedBorder: const UnderlineInputBorder().copyWith(
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 128, 21, 14),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 5),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Select State',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 30,
//                       width: 150,
//                       child: TextField(
//                         controller: state,
//                         cursorColor: Colors.red,
//                         decoration: InputDecoration(
//                           hintText: 'State*',
//                           focusedBorder: const UnderlineInputBorder().copyWith(
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 128, 21, 14),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const Text(
//               'Enter Pincode',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(
//               height: 30,
//               child: TextField(
//                 controller: pincode,
//                 cursorColor: Colors.red,
//                 decoration: InputDecoration(
//                   hintText: 'Pincode',
//                   focusedBorder: const UnderlineInputBorder().copyWith(
//                     borderSide: const BorderSide(
//                       color: Color.fromARGB(255, 128, 21, 14),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Center(
//               child: CustomButton(
//                 text: 'Save',
//                 onPress: () {
//                   Auth().updateDetails(
//                     body: {
//                       "firstName": fname.text,
//                       "lastName": lname.text,
//                       "email": playerData["player"]['email'] ?? "",
//                       "phone": playerData["player"]['phone'] ?? "",
//                       "gender": gender.text,
//                       "birthday": playerData["player"]['birthday'] ?? "",
//                       "addressLineOne": address1.text,
//                       "addressLineTwo": address2.text,
//                       "city": city.text,
//                       "state": state.text,
//                       "pincode": pincode.text,
//                     },
//                   );
//                 },
//                 size: const Size(100, 30),
//                 needShadow: false,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
