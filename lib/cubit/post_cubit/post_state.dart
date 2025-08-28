part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostInitial extends PostState {}

final class PostLoding extends PostState {}

final class PostSuccess extends PostState {}

final class PostFiler extends PostState {
  final String error;

  PostFiler({required this.error});
}
