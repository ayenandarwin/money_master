import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class AuthRepository {
  Future<ApiState> login(String endPoint, Object? body);
}

class AuthRepositoryImpl implements AuthRepository {
  late final HttpService _httpService;

  AuthRepositoryImpl(this._httpService);

  @override
  Future<ApiState> login(String endPoint, Object? body) async {
    final response = await _httpService.post(endPoint, body: body);
    print("Login Response...... $response");
    if (response is ErrorState) {
      print("Login Error State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);
  return AuthRepositoryImpl(httpService);
});
