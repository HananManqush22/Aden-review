import 'package:aden_review/model/post_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  static SearchCubit get(context) => BlocProvider.of(context);

  var post = <PostModel>[];
  void searchUser(String text) async {
    try {
      if (text.isEmpty) {
        post.clear();
        return print('=============================================== no data');
      } else {
        emit(SearchLoding());
        post.clear();
        var collection = FirebaseFirestore.instance
            .collection('user')
            .orderBy('usernam')
            .startAt([text.toLowerCase()]).endAt(
                [text.toLowerCase() + '\uf8ff']);
        var getSearch = await collection.get();
        List<PostModel> searchPost = getSearch.docs
            .map<PostModel>((data) => PostModel.formSnapshot(data))
            .toList();
        if (searchPost.isNotEmpty) {
          post.addAll(searchPost);
        }
        emit(SearchSuccess());
      }
    } catch (e) {
      emit(SearchFiler(error: e.toString()));
    }
  }
}
