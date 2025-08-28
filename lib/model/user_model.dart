import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String username;
  final String uid;
  final String emial;
  final String photoUrl;
  final String? fcmToken;

  UserModel({
    required this.username,
    required this.uid,
    required this.emial,
    required this.photoUrl,
    required this.fcmToken,
  });
  toJson() {
    return {
      'username': username,
      'uid': uid,
      'emial': emial,
      'photoUrl': photoUrl,
      'fcmToken': fcmToken,
    };
  }

  factory UserModel.formSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    return UserModel(
      username: data!['username'],
      uid: data['uid'],
      emial: data['emial'],
      photoUrl: data['photoUrl'],
      fcmToken: data['fcmToken'],
    );
  }
}
