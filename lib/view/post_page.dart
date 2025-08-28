import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/get_post_cubit/get_post_cubit.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/custom_appbar.dart';
import 'package:aden_review/widget/custom_search_textfile.dart';
import 'package:aden_review/widget/custom_text_button.dart';
import 'package:aden_review/widget/horizontal_listvew.dart';
import 'package:aden_review/widget/vertical_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => GetPostCubit()..getPost(),
        child: BlocConsumer<GetPostCubit, GetPostState>(
          listener: (context, state) {
            if (state is GetPostFiler) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            return Scaffold(
              body: SafeArea(
                child: Stack(
                  children: [
                    const BackgroundScreen(),
                    const CustomAppbar(),
                    Positioned(
                      top: 45,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: SizedBox(
                          width: (MediaQuery.of(context).size.width) - 20,
                          child: Row(
                            children: [
                              Text(
                                'اعلى التقييمات',
                                style: TextStyle(
                                    fontSize: 15.sp,
                                    color: lableColor,
                                    fontWeight: FontWeight.w600),
                              ),
                              const Spacer(),
                              Container(
                                  height: 20,
                                  width: 46,
                                  decoration: BoxDecoration(
                                    color: fillColor,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Center(
                                      child: CustomTextButton(
                                    onTap: () {},
                                    title: 'المزيد',
                                    color: lableColor,
                                  ))),
                            ],
                          ),
                        ),
                      ),
                    ),
                    HorizontalListvew(
                      post: GetPostCubit.get(context).post,
                    ),
                    const CustomSearchTextfile(),
                    VerticalListview(
                      post: GetPostCubit.get(context).post,
                    ),
                  ],
                ),
              ),
            );
          },
        ));
  }
}
