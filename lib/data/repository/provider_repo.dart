import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class ProviderRepository {
  Future<ApiState> getProviders(String endPoint);
}

class ProviderRepositoryImpl implements ProviderRepository {
  late final HttpService _httpService;

  ProviderRepositoryImpl(this._httpService);

  @override
  Future<ApiState> getProviders(String endPoint) async {
    final response = await _httpService.get(endPoint);
    log("Provider Response...... $response");
    if (response is ErrorState) {
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final providersRepositoryProvider = Provider<ProviderRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);
  return ProviderRepositoryImpl(httpService);
});
