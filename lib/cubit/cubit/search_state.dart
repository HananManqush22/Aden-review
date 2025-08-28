part of 'search_cubit.dart';

@immutable
sealed class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchLoding extends SearchState {}

final class SearchSuccess extends SearchState {}

final class SearchFiler extends SearchState {
  final String error;

  SearchFiler({required this.error});
}
