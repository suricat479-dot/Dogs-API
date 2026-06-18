import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month_4/lesson 3/bloc/dogs_bloc.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final DogsBloc _dogsBloc = DogsBloc();

  @override
  void initState() {
    _dogsBloc.add(LoadDogsImgEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<DogsBloc, DogsState>(
          bloc: _dogsBloc,
          builder: (context, state) {
            if (state is LoadedDogsState) {
              return ListView.builder(
                itemCount: state.listDogs.length,
                itemBuilder: (context, index ){
                  return Image.network(state.listDogs[index].url);
                }
              );
            }
            if (state is ErrorDogsState) {
              return Text(
                "ERROR",
                style: TextStyle(fontSize: 40, color: Colors.red),
              );
            }
            return CircularProgressIndicator();
          },
        ),
      ),
    );
  }
}
