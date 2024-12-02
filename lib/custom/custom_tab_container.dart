import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTabContainer extends StatelessWidget {
  final String title;
  final int tabIndex;
  final int index;
  final bool border;
  final double? height;
  final double? width;
  final Color? color;
  final Color? textColor;
  final BorderRadius? radius;
  final String? icon;
  final Color? unselectedColor;
  const CustomTabContainer({
    Key? key,
    required this.index,
    required this.title,
    required this.tabIndex,
    required this.border,
    this.height,
    this.width,
    this.color,
    this.textColor,
    this.radius,
    this.icon,
    this.unselectedColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 50,
      width: width ?? 65,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: index == tabIndex
            ? color ?? const Color.fromARGB(255, 125, 16, 8)
            : unselectedColor ?? Colors.grey[300],
        borderRadius: radius ?? BorderRadius.circular(10),
        border: !border
            ? index != tabIndex
                ? Border.all(
                    color: Colors.grey,
                  )
                : null
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon != null
              ? Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SvgPicture.asset(
                    icon!,
                    height: 22,
                    color: index == tabIndex
                        ? Colors.white
                        : unselectedColor == null
                            ? Colors.black
                            : Colors.white,
                  ),
                )
              : Container(),
          Text(
            title,
            style: TextStyle(
              color: index == tabIndex
                  ? textColor ?? Colors.white
                  : unselectedColor == null
                      ? const Color.fromARGB(255, 114, 114, 114)
                      : textColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
