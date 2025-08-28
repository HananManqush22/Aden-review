import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton(
      {super.key,
      required this.onTap,
      required this.title,
      required this.color,
      fontSize,
      fontWeight});
  final void Function()? onTap;
  final String title;
  final double fontSize = 10;
  final FontWeight fontWeight = FontWeight.w600;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(title,
          textAlign: TextAlign.start,
          style: TextStyle(
            color: color,
            fontWeight: fontWeight,
            fontSize: fontSize,
          )),
    );
  }
}
