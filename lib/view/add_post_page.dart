import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/post_cubit/post_cubit.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/custom_text_button.dart';
import 'package:aden_review/widget/snack_bar_messe.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  @override
  void initState() {
    getUser();
    super.initState();
  }

  String userName = '';
  String profilImag = '';
  String uid = '';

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
        create: (context) => PostCubit(),
        child: BlocConsumer<PostCubit, PostState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = PostCubit.get(context);

            return Scaffold(
                body: SafeArea(
              child: Stack(children: [
                const BackgroundScreen(),
                Positioned(
                  top: 20.h,
                  left: 15.w,
                  child: Container(
                      height: 30,
                      width: 56,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                          child: CustomTextButton(
                        onTap: () {
                          if (text.toString().isNotEmpty) {
                            cubit.creatPost(
                                postText: text.text,
                                uid: uid,
                                profilImag: profilImag,
                                userName: userName);
                            text.clear();
                          } else {
                            showSnackBar('the file is requert', context);
                          }
                        },
                        title: 'اضافة',
                        color: backGroundColor,
                      ))),
                ),
                Positioned(
                  top: 50.h,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: primaryColor,
                              backgroundImage: NetworkImage(profilImag),
                              radius: 25,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            Text(
                              userName,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width - 30,
                          child: Expanded(
                            child: TextFormField(
                              controller: text,
                              cursorColor: primaryColor,
                              keyboardType: TextInputType.name,
                              maxLines: 10,
                              decoration: const InputDecoration(
                                  hintText: 'ماذا تفكر ...',
                                  border: InputBorder.none),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ]),
            ));
          },
        ));
  }
}
