import 'package:flutter/material.dart';
import 'package:rummy/custom/custom_elevated_button.dart';
import 'package:rummy/repository/authentication.dart';

class PersonalDetails extends StatefulWidget {
  const PersonalDetails({super.key});

  @override
  State<PersonalDetails> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetails> {
  bool check1 = false, check2 = false;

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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'First Name',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                SizedBox(
                  height: 30,
                  width: 150,
                  child: TextField(
                    controller: fname,
                    cursorColor: Colors.red,
                    decoration: InputDecoration(
                      hintText: 'First Name*',
                      focusedBorder: const UnderlineInputBorder().copyWith(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 128, 21, 14),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Checkbox(
                  value: check1,
                  activeColor: Colors.red,
                  onChanged: (bool? val) {
                    setState(() {
                      check1 = val!;
                    });
                  },
                ),
                const Text(
                  'No First Name',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const Text(
              'Middle Name',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                SizedBox(
                  height: 30,
                  width: 150,
                  child: TextField(
                    controller: mname,
                    cursorColor: Colors.red,
                    decoration: InputDecoration(
                      hintText: 'Middle Name',
                      focusedBorder: const UnderlineInputBorder().copyWith(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 128, 21, 14),
                        ),
                      ),
                    ),
                  ),
                ),
                const Text(
                  'Optional',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const Text(
              'Last Name',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                SizedBox(
                  height: 30,
                  width: 150,
                  child: TextField(
                    controller: lname,
                    cursorColor: Colors.red,
                    decoration: InputDecoration(
                      hintText: 'Last Name*',
                      focusedBorder: const UnderlineInputBorder().copyWith(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 128, 21, 14),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Checkbox(
                  value: check2,
                  activeColor: Colors.red,
                  onChanged: (bool? val) {
                    setState(() {
                      check2 = val!;
                    });
                  },
                ),
                const Text(
                  'No Last Name',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Date of Birth',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                      width: 150,
                      child: TextField(
                        controller: dob,
                        cursorColor: Colors.red,
                        readOnly: true,
                        enabled: true,
                        onTap: () {
                          showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1950),
                            lastDate: DateTime.now(),
                          ).then((value) {
                            setState(() {
                              dob = TextEditingController.fromValue(
                                TextEditingValue(
                                    text:
                                        "${value!.day}-${value.month}-${value.year}"),
                              );
                            });
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Date of Birth',
                          focusedBorder: const UnderlineInputBorder().copyWith(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 128, 21, 14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Gender',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                      width: 150,
                      child: TextField(
                        controller: gender,
                        cursorColor: Colors.red,
                        decoration: InputDecoration(
                          hintText: 'Gender',
                          focusedBorder: const UnderlineInputBorder().copyWith(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 128, 21, 14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Text(
              'Address line 1',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            SizedBox(
              height: 30,
              child: TextField(
                controller: address1,
                cursorColor: Colors.red,
                decoration: InputDecoration(
                  hintText: 'Address Line 1',
                  focusedBorder: const UnderlineInputBorder().copyWith(
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 128, 21, 14),
                    ),
                  ),
                ),
              ),
            ),
            const Text(
              'Address line 2',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            SizedBox(
              height: 30,
              child: TextField(
                controller: address2,
                cursorColor: Colors.red,
                decoration: InputDecoration(
                  hintText: 'Address line 2',
                  focusedBorder: const UnderlineInputBorder().copyWith(
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 128, 21, 14),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select City',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                      width: 150,
                      child: TextField(
                        controller: city,
                        cursorColor: Colors.red,
                        decoration: InputDecoration(
                          hintText: 'City*',
                          focusedBorder: const UnderlineInputBorder().copyWith(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 128, 21, 14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select State',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                      width: 150,
                      child: TextField(
                        controller: state,
                        cursorColor: Colors.red,
                        decoration: InputDecoration(
                          hintText: 'State*',
                          focusedBorder: const UnderlineInputBorder().copyWith(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 128, 21, 14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Text(
              'Enter Pincode',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),
            SizedBox(
              height: 30,
              child: TextField(
                controller: pincode,
                cursorColor: Colors.red,
                decoration: InputDecoration(
                  hintText: 'Pincode',
                  focusedBorder: const UnderlineInputBorder().copyWith(
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 128, 21, 14),
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: CustomButton(
                text: 'Save',
                onPress: () {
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
                size: const Size(100, 30),
                needShadow: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
