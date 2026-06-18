import 'package:dio/dio.dart';
import 'dog_model.dart';

final class Repository {
  final Dio _dio = Dio();

  Future<List<DogModel>> GetAllDogs() async{
    final Response response = await _dio.get("https://pro-api.thedogapi.com/v1/images/search?&page=0&limit=10");
    final List<DogModel> listDogs = <DogModel>[];
    response.data.forEach((model){
      listDogs.add(DogModel.fromJson(model));
    });
    return listDogs;
  }
}