import 'package:dio/dio.dart';
import 'package:dio_a_json/model/user_model.dart';

class ApiService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));
  Future<List<UserModel>> fetchUser() async {
    final response = await dio.get("/users");
    final List data = response.data["users"];
    return data.map((json) => UserModel.fromJson(json)).toList();
  }
}
