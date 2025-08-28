import 'package:aden_review/cubit/splace_cubit/splace_cubit.dart';
import 'package:aden_review/widget/background_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplacePage extends StatefulWidget {
  const SplacePage({super.key});

  @override
  State<SplacePage> createState() => _SplacePageState();
}

class _SplacePageState extends State<SplacePage> {
  @override
  void initState() {
    SplaceCubit.get(context).splaceIntal(context);

    super.initState();
  }

  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundScreen(),
          Center(
            child: Container(
                width: 65.w,
                height: 65.h,
                child: Image.asset('assets/images/icon.png')),
          )
        ],
      ),
    );
  }
}
