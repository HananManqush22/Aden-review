import 'package:aden_review/firebase_filer/login_filer.dart';
import 'package:aden_review/widget/snack_bar_messe.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);

  FirebaseMessaging messaging = FirebaseMessaging.instance;

  Future<void> logInWithEmailAndPassword(
      {required String email,
      required String password,
      required context}) async {
    try {
      emit(LogInLoding());

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = FirebaseAuth.instance.currentUser;

      // إعادة تحميل معلومات المستخدم في عملية التحقق
      await user?.reload();

      // التحقق من  المستخدم ادا ضغظ على الربط الدي تم ارسالة الى البريد الالكتروني
      if (user != null && user.emailVerified) {
        //await saveTokenToDatabase(user.uid);
        emit(LogInSuccess());
      } else {
        emit(LogInFiler(
            error: 'الرجاء التحقق من بريدك الإلكتروني قبل تسجيل الدخول'));
      }
    } on LogInWithEmailAndPasswordFailure catch (e) {
      emit(LogInFiler(error: e.message));
    } catch (_) {
      showSnackBar('حدث خطأ غير متوقع', context);
    }
  }

  Future<void> saveTokenToDatabase(String userId) async {
    String? token = await messaging.getToken();
    if (token != null) {
      FirebaseFirestore.instance
          .collection('user')
          .doc(userId)
          .update({'fcmToken': token});
    }
  }

  // Future<void> forgetPassword({required String email}) async {
  //   await FirebaseAuth.instance
  //       .sendPasswordResetEmail(email: email)
  //       .then((value) {
  //     emit(ForgetPassowrdSuccess());
  //   }).catchError((onError) {
  //     print(ForgetPassowrdFiler(error: onError.toString()));
  //     print(onError.toString());
  //   });
  // }
}
