part of 'get_post_cubit.dart';

@immutable
sealed class GetPostState {}

final class GetPostInitial extends GetPostState {}

final class GetPostLoding extends GetPostState {}

final class GetPostSuccess extends GetPostState {}

final class GetPostFiler extends GetPostState {
  final String error;

  GetPostFiler({required this.error});
}