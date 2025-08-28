part of 'user_review_cubit.dart';

@immutable
sealed class UserReviewState {}

final class UserReviewInitial extends UserReviewState {}

final class AddReviewLoding extends UserReviewState {}

final class AddReviewSuccess extends UserReviewState {}

final class AddReviewFiler extends UserReviewState {
  final String error;

  AddReviewFiler({required this.error});
}
