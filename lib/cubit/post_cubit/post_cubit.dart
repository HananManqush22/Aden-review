import 'package:aden_review/model/post_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(PostInitial());
  static PostCubit get(context) => BlocProvider.of(context);

  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  creatPost(
      {required String postText,
      required String uid,
      required profilImag,
      required String userName}) async {
    String postId = const Uuid().v1();
    PostModel model = PostModel(
      postText: postText,
      uid: uid,
      createdAt: FieldValue.serverTimestamp(),
      rating: 0.0,
      postId: postId,
      profilImag: profilImag,
      userName: userName,
      ratingsCount: 0,
      totalRatingsSum: 0.0,
    );
    emit(PostLoding());
    await firestore
        .collection('post')
        .doc(postId)
        .set(model.toJson())
        .then((value) {
      emit(PostSuccess());
    }).catchError((onError) {
      emit(PostFiler(error: onError.toString()));
    });
  }
}
