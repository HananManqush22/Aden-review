import 'package:aden_review/model/user_model.dart';
import 'package:aden_review/view/home_page.dart';
import 'package:aden_review/view/log_in_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splace_state.dart';

class SplaceCubit extends Cubit<SplaceState> {
  SplaceCubit() : super(SplaceInitial());
  static SplaceCubit get(context) => BlocProvider.of(context);

  FirebaseFirestore firestore = FirebaseFirestore.instance;
  String? user = FirebaseAuth.instance.currentUser?.uid;
  bool? verified = FirebaseAuth.instance.currentUser?.emailVerified;
  var curentUser = <UserModel>[];
  getUser() async {
    emit(GetUserLoding());
    try {
      var qury;
      qury = await firestore.collection('user').doc(user).get();
      curentUser = qury.docs
          .map<UserModel>((data) => UserModel.formSnapshot(data))
          .toList();

      print('...........................................');
      print(curentUser);
      emit(GetUserSuccess());
    } catch (e) {
      emit(GetUserFiler(error: onError.toString()));
      print(e.toString());
    }
  }

  //sendEmailVerification()
  void splaceIntal(context) {
    Future.delayed(const Duration(seconds: 2), () async {
      if (user != null && verified!) {
        await getUser();

        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HomePage(),
            ));
        emit(SplaceSuccess());
      } else {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LogInPage(),
            ));
        emit(SplaceSuccess());
      }
    });
  }

  Future<void> singOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
