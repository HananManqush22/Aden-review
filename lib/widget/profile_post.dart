import 'package:aden_review/config/color.dart';
import 'package:aden_review/model/post_model.dart';
import 'package:flutter/material.dart';

class ProfilePost extends StatelessWidget {
  const ProfilePost({super.key, required this.post});
  final PostModel post;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
          color: backGroundColor,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 0.3,
              blurRadius: 2,
            ),
          ]),
      child: Center(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          post.postText,
          maxLines: 3,
        ),
      )),
    );
  }
}
