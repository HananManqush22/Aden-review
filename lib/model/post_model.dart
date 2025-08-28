import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String postText;
  final String uid;
  final double rating;
  final int ratingsCount;
  final double? totalRatingsSum;
  final createdAt;
  final String postId;
  final String profilImag;
  final String userName;
  PostModel({
    required this.postText,
    required this.uid,
    required this.createdAt,
    required this.rating,
    required this.postId,
    required this.profilImag,
    required this.userName,
    required this.ratingsCount,
    required this.totalRatingsSum,
  });
  toJson() {
    return {
      'postText': postText,
      'uid': uid,
      'createdAt': createdAt,
      'rating': rating,
      'postId': postId,
      'profilImag': profilImag,
      'userName': userName,
      'ratingsCount': ratingsCount,
      'totalRatingsSum': totalRatingsSum,
    };
  }

  factory PostModel.formSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    return PostModel(
        profilImag: data!['profilImag'],
        postText: data['postText'],
        uid: data['uid'],
        createdAt: data['createdAt'],
        rating: data['rating'],
        postId: data['postId'],
        userName: data['userName'],
        ratingsCount: data['ratingsCount'],
        totalRatingsSum: data['totalRatingsSum']);
  }
}
