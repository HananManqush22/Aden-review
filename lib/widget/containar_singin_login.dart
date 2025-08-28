import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContainarSinginLogin extends StatelessWidget {
  const ContainarSinginLogin({super.key, required this.item});
  final Widget item;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 200.h,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
            height: 400.h,
            width: MediaQuery.of(context).size.width - 40,
            decoration: BoxDecoration(
                color: backGroundColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.4),
                    spreadRadius: 0.3,
                    blurRadius: 5,
                  ),
                ]),
            child: item),
      ),
    );
  }
}
