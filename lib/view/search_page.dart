import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/cubit/search_cubit.dart';
import 'package:aden_review/model/post_model.dart';
import 'package:aden_review/widget/%20custom_text_filed.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:aden_review/widget/vertical_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class search_page extends StatelessWidget {
  const search_page({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => SearchCubit(),
        child: BlocConsumer<SearchCubit, SearchState>(
          listener: (context, state) {},
          builder: (context, state) {
            List<PostModel> model = SearchCubit.get(context).post;
            return Scaffold(
                body: SafeArea(
              child: Stack(
                children: [
                  const BackgroundScreen(),
                  Column(
                    children: [
                      Positioned(
                        top: 40.h,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Container(
                            width: (MediaQuery.of(context).size.width) - 25,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    spreadRadius: 0.3,
                                    blurRadius: 5,
                                  ),
                                ]),
                            child: CustomTextFiled(
                              hint: 'بحث',
                              onChanged: (value) {
                                SearchCubit.get(context).searchUser(value);
                              },
                              color: backGroundColor,
                            ),
                          ),
                        ),
                      ),
                      state is SearchLoding
                          ? const Center(
                              child: Text('لا يوجد مستخدم بنفس الاسم'))
                          : Expanded(child: VerticalListview(post: model)),
                    ],
                  ),
                ],
              ),
            ));
          },
        ));
  }
}


























//  SafeArea(
//         child: Stack(
//           children: [
//             BackgroundScreen(),
//           ],
//         ),
//       ),
      // body: SafeArea(
      //   child: Padding(
      //       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
      //       child: ListView.builder(
      //         itemCount: 5,
      //         itemBuilder: (context, index) => Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             Row(
      //               children: [
      //                 const CircleAvatar(
      //                   // backgroundImage: NetworkImage(),
      //                   backgroundColor: primaryColor,
      //                   radius: 18,
      //                 ),
      //                 SizedBox(width: 5.w),
      //                 const Text('محمد علي'),
      //                 const Spacer(),
      //                 IconButton(
      //                     onPressed: () {},
      //                     icon: const Icon(Icons.more_vert)),
      //               ],
      //             ),
      //             SizedBox(
      //               height: 1.h,
      //             ),
      //             const Text(
      //               'منشور جديد منشور جديد',
      //               maxLines: 2,
      //             ),
      //             SizedBox(
      //               height: 5.h,
      //             ),
      //             Container(
      //               height: 1,
      //               width: (MediaQuery.of(context).size.width) - 20,
      //               color: fillColor,
      //             )
      //           ],
      //         ),
      //       )),
      // )
    