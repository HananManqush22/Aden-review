import 'package:aden_review/model/post_model.dart';
import 'package:aden_review/widget/item_listvew.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorizontalListvew extends StatelessWidget {
  const HorizontalListvew({
    super.key,
    required this.post,
  });
  final List<PostModel> post;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 63.h,
      child: Expanded(
        child: SizedBox(
          height: 180.h,
          width: (MediaQuery.of(context).size.width),
          child: ListView.builder(
            itemCount: post.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => ItemListvew(
              higth: 150.h,
              width: 250.h,
              maxline: 3,
              post: post[index],
            ),
          ),
        ),
      ),
    );
  }
}
