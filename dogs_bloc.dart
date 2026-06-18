import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:month_4/lesson%203/repositories/dog_model.dart';
import 'package:month_4/lesson 3/repositories/repository.dart';

part 'dogs_event.dart';
part 'dogs_state.dart';

class DogsBloc extends Bloc<DogsEvent, DogsState> {
  final Repository repository = Repository();
  DogsBloc() : super(DogsInitial()) {
    on<LoadDogsImgEvent>((
      LoadDogsImgEvent event,
      Emitter<DogsState> emit,
    ) async {
      try {
        emit(LoadingDogsState());
        final List<DogModel> listDogs = await repository.GetAllDogs();
        emit(LoadedDogsState(listDogs: listDogs));
      } catch (e) {
        emit(ErrorDogsState());
      }
    });
  }
}
