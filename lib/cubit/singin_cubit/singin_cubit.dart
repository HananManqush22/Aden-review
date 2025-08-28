import 'dart:typed_data';
import 'package:aden_review/firebase_filer/singin_filer.dart';
import 'package:aden_review/model/user_model.dart';
import 'package:aden_review/widget/snack_bar_messe.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'singin_state.dart';

class SinginCubit extends Cubit<SinginState> {
  SinginCubit() : super(SinginInitial());
  static SinginCubit get(context) => BlocProvider.of(context);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  Uint8List? imag;
  pickImag() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        requestFullMetadata: false,
        maxHeight: 1920,
        maxWidth: 1920);
    if (image != null) {
      return image.readAsBytes();
    }
    // ignore: unused_element
  }

  selectImage() async {
    Uint8List? image;
    if (image == '') {
    } else {
      image = await pickImag();
      imag = image;
      emit(PickImageSuccess());
    }
  }

  Future<void> signUp(
      {required String email,
      required String password,
      required userName,
      required context}) async {
    try {
      emit(SinginLoding());
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      String photoUrl = await uploadImage(image: imag!);
      UserModel model = UserModel(
          username: userName,
          uid: _auth.currentUser!.uid,
          emial: email,
          photoUrl: photoUrl,
          fcmToken: '');
      firestore
          .collection('user')
          .doc(_auth.currentUser!.uid)
          .set(model.toJson());

      await _auth.currentUser?.sendEmailVerification();
      emit(SinginSuccess());
    } on SignUpWithEmailAndPasswordFailure catch (e) {
      emit(SinginFiler(error: e.message));
    } catch (_) {
      showSnackBar('حدث خطأ غير متوقع', context);
    }
  }

  Future<String> uploadImage({required Uint8List? image}) async {
    if (image == null) {
      return '';
    } else {
      var imageName = DateTime.now().millisecondsSinceEpoch.toString();
      var storageRef =
          FirebaseStorage.instance.ref().child('profilePice/$imageName.jpg');

      UploadTask uploadTask = storageRef.putData(image);
      TaskSnapshot snap = await uploadTask;

      String downloadUel = await snap.ref.getDownloadURL();

      return downloadUel;
    }
  }
}
