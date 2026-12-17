import 'package:dio_a_json/model/user_model.dart';

abstract class ApiState {}

class ApiIntial extends ApiState {}

class ApiLoading extends ApiState {}

class ApiSuccess extends ApiState {
  final List<UserModel> users;
  ApiSuccess(this.users);
}

class ApiError extends ApiState {
  final String message;
  ApiError(this.message);
}
