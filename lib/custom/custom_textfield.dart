import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController _phone;
  final String hint;
  final int? maxLength;
  final TextInputType type;
  final Icon icon;
  final bool padding;
  const CustomTextField({
    Key? key,
    required TextEditingController phone,
    required this.hint,
    this.maxLength,
    required this.type,
    required this.icon,
    required this.padding,
  })  : _phone = phone,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ? const EdgeInsets.all(8.0) : const EdgeInsets.all(0),
      child: TextField(
        controller: _phone,
        maxLength: maxLength,
        maxLengthEnforcement: MaxLengthEnforcement.enforced,
        obscureText: type == TextInputType.visiblePassword ? true : false,
        keyboardType: type,
        decoration: InputDecoration(
          border: const OutlineInputBorder().copyWith(
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedBorder: const OutlineInputBorder().copyWith(
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 128, 21, 14),
            ),
          ),
          iconColor: const Color.fromARGB(255, 128, 21, 14),
          prefixIconColor: const Color.fromARGB(255, 128, 21, 14),
          hintText: hint,
          counterText: '',
          prefixIcon: icon,
        ),
      ),
    );
  }
}
