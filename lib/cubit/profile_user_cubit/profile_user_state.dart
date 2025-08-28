part of 'profile_user_cubit.dart';

@immutable
sealed class ProfileUserState {}

final class ProfileUserInitial extends ProfileUserState {}

final class GetUserLoding extends ProfileUserState {}

final class GetUserSuccess extends ProfileUserState {}

final class GetUserFiler extends ProfileUserState {
  final String error;

  GetUserFiler({required this.error});
}

final class GetPostUserLoding extends ProfileUserState {}

final class GetPostUserSuccess extends ProfileUserState {}

final class GetPostUserFiler extends ProfileUserState {
  final String error;

  GetPostUserFiler({required this.error});
}
