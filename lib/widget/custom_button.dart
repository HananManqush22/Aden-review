import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key, this.onTap, this.isLoding = false, required this.title});
  final void Function()? onTap;
  final bool isLoding;
  final String title;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 55,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: isLoding
              ? const CircularProgressIndicator(
                  color: backGroundColor,
                )
              : Text(
                  title,
                  style: const TextStyle(
                      fontSize: 19,
                      color: backGroundColor,
                      fontWeight: FontWeight.w400),
                ),
        ),
      ),
    );
  }
}
