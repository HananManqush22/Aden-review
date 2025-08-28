import 'package:aden_review/config/color.dart';
import 'package:aden_review/view/search_page.dart';
import 'package:aden_review/widget/%20custom_text_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchTextfile extends StatelessWidget {
  const CustomSearchTextfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 245.h,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
        ),
        child: Container(
          width: (MediaQuery.of(context).size.width) - 25,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  spreadRadius: 0.3,
                  blurRadius: 5,
                ),
              ]),
          child: InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const search_page(),
                  ));
            },
            child: const CustomTextFiled(
              hint: 'بحث',
              color: backGroundColor,
            ),
          ),
        ),
      ),
    );
  }
}
