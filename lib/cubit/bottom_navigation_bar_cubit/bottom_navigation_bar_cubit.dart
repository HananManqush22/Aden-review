import 'package:aden_review/view/add_post_page.dart';
import 'package:aden_review/view/search_page.dart';
import 'package:aden_review/view/post_page.dart';
import 'package:aden_review/view/user_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'bottom_navigation_bar_state.dart';

class BottomNavigationBarCubit extends Cubit<BottomNavigationBarState> {
  BottomNavigationBarCubit() : super(BottomNavigationBarInitial());
  static BottomNavigationBarCubit get(context) => BlocProvider.of(context);
  List<Widget> screens = const [
    PostPage(),
    UserPage(),
    AddPostPage(),
    search_page(),
  ];
  List<BottomNavigationBarItem> bottomNavigationBar = const [
    BottomNavigationBarItem(
        icon: Icon(
          Icons.home,
        ),
        label: ''),
    BottomNavigationBarItem(
        icon: Icon(
          Icons.people,
        ),
        label: ''),
    BottomNavigationBarItem(
        icon: Icon(
          Icons.add,
        ),
        label: ''),
    BottomNavigationBarItem(
        icon: Icon(
          Icons.search,
        ),
        label: ''),
  ];
  int curentIndext = 0;
  newIndext(indext) {
    curentIndext = indext;
    emit(BottomNavigationBarSuccess());
  }
}
