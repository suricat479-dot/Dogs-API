part of 'dogs_bloc.dart';


@immutable
sealed class DogsState {}

final class DogsInitial extends DogsState {}

final class LoadingDogsState extends DogsState {}

final class ErrorDogsState extends DogsState {}

final class LoadedDogsState extends DogsState {
  final List<DogModel> listDogs;
  LoadedDogsState({required this.listDogs});
}
