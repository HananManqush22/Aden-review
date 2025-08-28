import 'package:aden_review/model/review_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

part 'user_review_state.dart';

class UserReviewCubit extends Cubit<UserReviewState> {
  UserReviewCubit() : super(UserReviewInitial());

  FirebaseFirestore firestore = FirebaseFirestore.instance;
  static UserReviewCubit get(context) => BlocProvider.of(context);

  addReview(
      {required String reviewText,
      required String uid,
      required profilImag,
      required double rating,
      required String userName,
      required postId}) async {
    String reviewId = const Uuid().v1();
    ReveiwModel model = ReveiwModel(
        reviewText: reviewText,
        uid: uid,
        createdAt: FieldValue.serverTimestamp(),
        rating: rating,
        reveiwId: reviewId,
        profilImag: profilImag,
        userName: userName);

    emit(AddReviewLoding());
    try {
      final postRef = firestore.collection('post').doc(postId);
      //add review to firebasse
      await postRef.collection('review').doc(reviewId).set(model.toJson());
      //update rating post data in firebase
      await firestore.runTransaction((transaction) async {
        DocumentSnapshot postSnapshot = await transaction.get(postRef);
        if (postSnapshot.exists) {
          var snapshotData = postSnapshot.data();
          if (snapshotData is Map<String, dynamic>) {
            double totalRatingsSum = snapshotData['totalRatingsSum'];
            int ratingsCount = snapshotData['ratingsCount'];
            totalRatingsSum += rating;
            ratingsCount += 1;

            double averageRating = totalRatingsSum / ratingsCount;
            transaction.update(postRef, {
              'totalRatingsSum': totalRatingsSum,
              'ratingsCount': ratingsCount,
              'rating': averageRating,
            });
          }
        }
      });
      emit(AddReviewSuccess());
    } catch (e) {
      emit(AddReviewFiler(error: e.toString()));
    }
  }
}
