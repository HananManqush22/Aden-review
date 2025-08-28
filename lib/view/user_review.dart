import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/user_review_cubit/user_review_cubit.dart';
import 'package:aden_review/widget/custom_text_button.dart';
import 'package:aden_review/widget/review_card.dart';
import 'package:aden_review/widget/snack_bar_messe.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserReview extends StatefulWidget {
  const UserReview({super.key, required this.postId});

  @override
  State<UserReview> createState() => _UserReviewState();
  final String postId;
}

class _UserReviewState extends State<UserReview> {
  @override
  void initState() {
    getUser();
    super.initState();
  }

  String userName = '';
  String profilImag = '';
  String uid = '';
  double ratingValue = 0.0;
  getUser() async {
    try {
      var value = await FirebaseFirestore.instance
          .collection('user')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();

      if (mounted) {
        setState(() {
          userName = value['username'];
          profilImag = value['photoUrl'];
          uid = value['uid'];
        });
      }
    } catch (onError) {
      showSnackBar(onError.toString(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController text = TextEditingController();

    return BlocProvider(
        create: (context) => UserReviewCubit(),
        child: BlocConsumer<UserReviewCubit, UserReviewState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(
                backgroundColor: backGroundColor,
                title: const Text('التقييمات'),
                centerTitle: false,
              ),
              body: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('post')
                      .doc(widget.postId)
                      .collection('review')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          backgroundColor: primaryColor,
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: snapshot.data?.docs.length,
                      itemBuilder: (context, index) => ReviewCard(
                        model: (snapshot.data! as dynamic).docs[index],
                      ),
                    );
                  }),
              bottomNavigationBar: SafeArea(
                  child: Container(
                height: 80.h,
                margin: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                padding: EdgeInsets.only(left: 16.w, right: 8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(profilImag),
                          backgroundColor: primaryColor,
                          radius: 18,
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(right: 8.w, left: 16.w),
                            child: TextFormField(
                              controller: text,
                              cursorColor: primaryColor,
                              decoration: const InputDecoration(
                                  hintText: 'اكتب تقييم',
                                  border: InputBorder.none),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Row(children: [
                      RatingBar.builder(
                        itemSize: 23,
                        initialRating: 2,
                        unratedColor: lableColor,
                        minRating: 1,
                        direction: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, _) => const Icon(
                          Icons.star,
                          color: primaryColor,
                        ),
                        onRatingUpdate: (rating) => ratingValue = rating,
                      ),
                      const Spacer(),
                      Container(
                          height: 30,
                          width: 56,
                          padding: EdgeInsets.symmetric(
                              vertical: 8.h, horizontal: 8.w),
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                              child: CustomTextButton(
                            onTap: () {
                              UserReviewCubit.get(context).addReview(
                                  reviewText: text.text,
                                  uid: uid,
                                  profilImag: profilImag,
                                  rating: ratingValue,
                                  userName: userName,
                                  postId: widget.postId);
                              text.clear();
                            },
                            title: 'اضافة',
                            color: backGroundColor,
                          ))),
                    ]),
                  ],
                ),
              )),
            );
          },
        ));
  }
}
