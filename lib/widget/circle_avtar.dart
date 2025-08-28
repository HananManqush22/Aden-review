import 'dart:typed_data';

import 'package:aden_review/cubit/singin_cubit/singin_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircleAvtar extends StatelessWidget {
  const CircleAvtar({
    super.key,
    required this.image,
  });
  final Uint8List? image;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: (MediaQuery.of(context).size.width / 2) - 50,
          vertical: 80.h),
      child: Column(
        children: [
          Stack(
            children: [
              image != null
                  ? CircleAvatar(
                      radius: 46,
                      backgroundImage:
                          MemoryImage(SinginCubit.get(context).imag!))
                  : const CircleAvatar(
                      radius: 46,
                      backgroundImage: NetworkImage(
                          'https://www.shutterstock.com/image-vector/default-avatar-profile-vector-user-260nw-1705357234.jpg'),
                    ),
              Positioned(
                bottom: -8.h,
                left: 50.w,
                child: IconButton(
                  onPressed: () {
                    SinginCubit.get(context).selectImage();
                  },
                  icon: const Icon(
                    Icons.add_a_photo,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
