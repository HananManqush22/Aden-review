part of 'splace_cubit.dart';

@immutable
sealed class SplaceState {}

final class SplaceInitial extends SplaceState {}

final class SplaceLoding extends SplaceState {}

final class SplaceSuccess extends SplaceState {}

final class GetUserLoding extends SplaceState {}

final class GetUserSuccess extends SplaceState {}

final class GetUserFiler extends SplaceState {
  final String error;

  GetUserFiler({required this.error});
}
