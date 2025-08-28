import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LineItem extends StatelessWidget {
  const LineItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1.h,
      width: (MediaQuery.of(context).size.width / 2) - 75,
      color: fillColor,
    );
  }
}
