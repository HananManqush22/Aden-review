import 'package:aden_review/model/post_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_post_state.dart';

class GetPostCubit extends Cubit<GetPostState> {
  GetPostCubit() : super(GetPostInitial());
  static GetPostCubit get(context) => BlocProvider.of(context);
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  var post = <PostModel>[];

  getPost() async {
    emit(GetPostLoding());
    try {
      firestore.collection('post').snapshots().listen((snapshot) {
        post = snapshot.docs
            .map<PostModel>((data) => PostModel.formSnapshot(data))
            .toList();

        emit(GetPostSuccess());
      });
    } catch (e) {
      emit(GetPostFiler(error: e.toString()));
    }
  }
}
