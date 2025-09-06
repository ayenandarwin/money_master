import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class InfiniteRepository {
  Future<dynamic> fetchData(String endPoint, {Map<String, dynamic>? params, Object? body});
}

class InfiniteRepositoryImpl implements InfiniteRepository {
  late final HttpService _httpService;

  InfiniteRepositoryImpl(this._httpService);

  @override
  Future<ApiState> fetchData(String endPoint, {Map<String, dynamic>? params, Object? body}) async {
    final response = await _httpService.get(endPoint, queryParameters: params, body: body);
    return response;
  }
}

final infiniteRepositoryProvider = Provider<InfiniteRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);

  return InfiniteRepositoryImpl(httpService);
});
