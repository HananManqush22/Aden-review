import 'package:aden_review/config/color.dart';
import 'package:aden_review/widget/star_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.model});
  final model;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(model['profilImag']),
                backgroundColor: primaryColor,
                radius: 18,
              ),
              SizedBox(width: 5.w),
              Text(
                model['userName'],
              ),
              const Spacer(),
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
            ],
          ),
          SizedBox(
            height: 3.h,
          ),
          Row(
            children: [
              StarIcon(value: model['rating']),
            ],
          ),
          SizedBox(
            height: 8.h,
          ),
          ReadMoreText(
            model['reviewText'],
            trimLines: 2,
            trimMode: TrimMode.Line,
            trimExpandedText: 'اقل',
            trimCollapsedText: 'المزيد',
          )
        ],
      ),
    );
  }
}
