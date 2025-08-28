import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleSingLogIn extends StatelessWidget {
  const TitleSingLogIn({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 30.h,
        ),
        Center(
          child: Text(
            title,
            style: const TextStyle(
                color: primaryColor, fontWeight: FontWeight.w400, fontSize: 20),
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
      ],
    );
  }
}
