part of 'singin_cubit.dart';

@immutable
sealed class SinginState {}

final class SinginInitial extends SinginState {}

final class SinginLoding extends SinginState {}

final class SinginSuccess extends SinginState {}

final class SinginFiler extends SinginState {
  final String error;

  SinginFiler({required this.error});
}

final class PickImageLoding extends SinginState {}

final class PickImageSuccess extends SinginState {}

final class PickImageFiler extends SinginState {
  final String error;

  PickImageFiler({required this.error});
}
