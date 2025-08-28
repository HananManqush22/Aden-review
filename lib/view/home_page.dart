import 'package:aden_review/config/color.dart';
import 'package:aden_review/cubit/bottom_navigation_bar_cubit/bottom_navigation_bar_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => BottomNavigationBarCubit(),
        child: BlocConsumer<BottomNavigationBarCubit, BottomNavigationBarState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = BottomNavigationBarCubit.get(context);
            return Scaffold(
              bottomNavigationBar: BottomNavigationBar(
                onTap: (index) {
                  cubit.newIndext(index);
                },
                elevation: 0,
                currentIndex: cubit.curentIndext,
                backgroundColor: Colors.white,
                fixedColor: primaryColor,
                unselectedItemColor: lableColor,
                items: cubit.bottomNavigationBar,
              ),
              body: cubit.screens[cubit.curentIndext],
            );
          },
        ));
  }
}
