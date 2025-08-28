import 'package:aden_review/model/post_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_user_state.dart';

class ProfileUserCubit extends Cubit<ProfileUserState> {
  ProfileUserCubit() : super(ProfileUserInitial());

  static ProfileUserCubit get(context) => BlocProvider.of(context);
  String userName = '';
  String profilImag = "";
  String postText = '';
  var post = <PostModel>[];
  getUser() async {
    try {
      emit(GetUserLoding());

      var value = await FirebaseFirestore.instance
          .collection('user')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();
      userName = value['username'];
      profilImag = value['photoUrl'];

      emit(GetUserSuccess());
    } catch (onError) {
      emit(GetUserFiler(error: onError.toString()));
    }
  }

  getPost() async {
    emit(GetPostUserLoding());
    try {
      var value = await FirebaseFirestore.instance
          .collection('post')
          .where('uid', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .get();
      post = value.docs
          .map<PostModel>((data) => PostModel.formSnapshot(data))
          .toList();
      emit(GetPostUserSuccess());
    } catch (e) {
      emit(GetPostUserFiler(error: e.toString()));
    }
  }
}
