part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LogInLoding extends LoginState {}

final class LogInSuccess extends LoginState {}

final class LogInFiler extends LoginState {
  final String error;

  LogInFiler({required this.error});
}

final class ForgetPassowrdSuccess extends LoginState {}

final class ForgetPassowrdFiler extends LoginState {
  final String error;

  ForgetPassowrdFiler({required this.error});
}
