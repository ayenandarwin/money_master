import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class CategoriesRepository {
  Future<ApiState> getCategories(String endPoint);
}

class CategoriesRepositoryImpl implements CategoriesRepository {
  late final HttpService _httpService;

  CategoriesRepositoryImpl(this._httpService);

  @override
  Future<ApiState> getCategories(String endPoint) async {
    final response = await _httpService.get(endPoint);
    log("Categories Response...... $response");
    if (response is ErrorState) {
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final categoriesRepositoryProvider = Provider<CategoriesRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);
  return CategoriesRepositoryImpl(httpService);
});