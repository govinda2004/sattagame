import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Function() onPress;
  final Size size;
  final double? textSize;
  final Color? color;
  final String? icon;
  final Color? textColor;
  final bool needShadow;
  final bool? paddingNeeded;
  const CustomButton({
    Key? key,
    required this.text,
    required this.onPress,
    required this.size,
    this.textSize,
    this.color,
    this.icon,
    this.textColor,
    required this.needShadow,
    this.paddingNeeded,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: paddingNeeded == null
          ? const EdgeInsets.all(8.0)
          : const EdgeInsets.all(0),
      child: BouncingWidget(
        onPressed: onPress,
        child: Container(
          decoration: BoxDecoration(
            boxShadow: needShadow
                ? [
                    const BoxShadow(
                      color: Color.fromARGB(255, 183, 181, 181),
                      blurRadius: 5.0,
                    ),
                  ]
                : [],
          ),
          child: Card(
            elevation: 5,
            shadowColor: Colors.grey,
            surfaceTintColor: Colors.grey,
            child: Container(
              height: size.height,
              width: size.width,
              decoration: BoxDecoration(
                color: color ?? const Color.fromARGB(255, 24, 140, 31),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    icon != null
                        ? Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: SvgPicture.asset(
                              icon!,
                              height: 25,
                              color: Colors.white,
                            ),
                          )
                        : Container(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: textSize ?? 12,
                          color: textColor ?? Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
