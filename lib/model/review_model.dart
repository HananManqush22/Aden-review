import 'package:cloud_firestore/cloud_firestore.dart';

class ReveiwModel {
  final String reviewText;
  final String uid;
  final double rating;
  final createdAt;
  final String reveiwId;
  final String profilImag;
  final String userName;
  ReveiwModel({
    required this.reviewText,
    required this.uid,
    required this.createdAt,
    required this.rating,
    required this.reveiwId,
    required this.profilImag,
    required this.userName,
  });
  toJson() {
    return {
      'reviewText': reviewText,
      'uid': uid,
      'createdAt': createdAt,
      'rating': rating,
      'reveiwId': reveiwId,
      'profilImag': profilImag,
      'userName': userName,
    };
  }

  factory ReveiwModel.formSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    return ReveiwModel(
        profilImag: data!['profilImag'],
        reviewText: data['reviewText'],
        uid: data['uid'],
        createdAt: data['createdAt'],
        rating: data['rating'],
        reveiwId: data['reveiwId'],
        userName: data['userName']);
  }
}
