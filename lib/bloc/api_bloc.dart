import 'package:dio_a_json/bloc/api_event.dart';
import 'package:dio_a_json/bloc/api_state.dart';
import 'package:dio_a_json/service/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApiBloc extends Bloc<ApiEvent, ApiState> {
  final ApiService apiService;
  ApiBloc(this.apiService) : super(ApiIntial()) {
    on<FetchUSer>((event, emit) async {
      emit(ApiLoading());

      try {
        final user = await apiService.fetchUser();
        emit(ApiSuccess(user));
      } catch (e) {
        emit(ApiError(e.toString()));
      }
    });
  }
}
