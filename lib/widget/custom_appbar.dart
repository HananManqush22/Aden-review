import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/splace_cubit/splace_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: IconButton(
              onPressed: () async {
                await SplaceCubit.get(context).singOut();
              },
              icon: const Icon(
                Icons.menu,
                color: primaryColor,
                size: 28,
              ),
            ),
          ),
          const Spacer(),
          Text(
            'ADENreviw',
            style: TextStyle(
                fontSize: 24.sp,
                color: primaryColor,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
