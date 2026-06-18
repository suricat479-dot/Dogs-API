part of 'dogs_bloc.dart';

@immutable
sealed class DogsEvent {}

final class LoadDogsImgEvent extends DogsEvent {}
