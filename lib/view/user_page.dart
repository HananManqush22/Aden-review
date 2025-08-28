import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/profile_user_cubit/profile_user_cubit.dart';
import 'package:aden_review/model/post_model.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/profile_post.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ProfileUserCubit()
          ..getUser()
          ..getPost(),
        child: BlocConsumer<ProfileUserCubit, ProfileUserState>(
          listener: (context, state) {},
          builder: (context, state) {
            List<PostModel> model = ProfileUserCubit.get(context).post;
            return Scaffold(
                body: Stack(
              children: [
                const BackgroundScreen(),
                Positioned(
                    top: 40.h,
                    right: (MediaQuery.of(context).size.width - 100) / 2,
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(
                              ProfileUserCubit.get(context).profilImag),
                          backgroundColor: primaryColor,
                          radius: 45,
                        ),
                        SizedBox(
                          height: 7.h,
                        ),
                        Text(
                          ProfileUserCubit.get(context).userName,
                          style: TextStyle(
                              fontSize: 16.sp,
                              color: primaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              ' المنشورات',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: primaryColor,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(
                              model.length.toString(),
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        )
                      ],
                    )),
                Positioned(
                  top: 180.h,
                  child: SizedBox(
                    width: (MediaQuery.of(context).size.width),
                    child: GridView.builder(
                      shrinkWrap: true,
                      itemCount: model.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 5,
                              mainAxisSpacing: 1.5,
                              childAspectRatio: 1),
                      itemBuilder: (context, indext) => ProfilePost(
                        post: model[indext],
                      ),
                    ),
                  ),
                )
              ],
            ));
          },
        ));
  }
}
