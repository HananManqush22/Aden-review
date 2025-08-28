import 'package:aden_review/config/color.dart';
import 'package:aden_review/model/post_model.dart';
import 'package:aden_review/view/user_review.dart';
import 'package:aden_review/widget/custom_text_button.dart';
import 'package:aden_review/widget/star_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';

class ItemListvew extends StatelessWidget {
  const ItemListvew(
      {super.key,
      required this.higth,
      required this.width,
      required this.maxline,
      required this.post});
  final double higth;
  final double width;
  final int maxline;
  final PostModel post;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
      child: Expanded(
        child: Container(
          width: width,
          height: higth,
          decoration: BoxDecoration(
              color: backGroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  spreadRadius: 0.3,
                  blurRadius: 5,
                ),
              ],
              borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: EdgeInsets.all(8.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: primaryColor,
                      backgroundImage: NetworkImage(post.profilImag),
                      radius: 20,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      post.userName,
                    ),
                    const Spacer(),
                    IconButton(
                        onPressed: () {}, icon: const Icon(Icons.more_horiz)),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                ReadMoreText(
                  post.postText,
                  trimLines: maxline,
                  trimExpandedText: 'اقل',
                  trimCollapsedText: 'المزيد',
                  trimMode: TrimMode.Line,
                  colorClickableText: primaryColor,
                ),
                const Spacer(),
                Row(
                  children: [
                    StarIcon(
                      value: post.rating,
                    ),
                    const Spacer(),
                    CustomTextButton(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => UserReview(
                                postId: post.postId,
                              ),
                            ));
                      },
                      title: 'التقييمات',
                      color: lableColor,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
