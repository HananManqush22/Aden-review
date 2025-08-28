import 'package:aden_review/model/post_model.dart';
import 'package:aden_review/widget/item_listvew.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerticalListview extends StatelessWidget {
  const VerticalListview({super.key, required this.post});

  final List<PostModel> post;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 295.h,
      child: Expanded(
        child: SizedBox(
          height: (MediaQuery.of(context).size.height) - 440,
          width: (MediaQuery.of(context).size.width),
          child: ListView.builder(
            itemCount: post.length,
            itemBuilder: (context, index) => ItemListvew(
              higth: 200.h,
              width: (MediaQuery.of(context).size.width),
              maxline: 4,
              post: post[index],
            ),
          ),
        ),
      ),
    );
  }
}
