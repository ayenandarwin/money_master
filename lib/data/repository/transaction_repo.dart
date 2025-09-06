import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class TransactionRepository {
  Future<ApiState> fetchTransactionData(String endPoint, Object? body);
  Future<ApiState> createIncome(String endPoint, Object? body);
  Future<ApiState> createExpanse(String endPoint, Object? body);
}

class TransactionRepositoryImpl implements TransactionRepository {
  late final HttpService _httpService;

  TransactionRepositoryImpl(this._httpService);

  @override
  Future<ApiState> fetchTransactionData(String endPoint, Object? body) async {
    final response = await _httpService.get(endPoint, body: body);
    log("Transaction Response...... $response");
    if (response is ErrorState) {
      log("Transaction Error State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> createExpanse(String endPoint, Object? body) async{
    final response = await _httpService.post(endPoint, body: body);
    log("Transaction Response...... $response");
    if (response is ErrorState) {
      log("Crate Expanse State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> createIncome(String endPoint, Object? body) async{
    final response = await _httpService.post(endPoint, body: body);
    log("Create Income Response...... $response");
    if (response is ErrorState) {
      log("Transaction Error State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final httpService = ref.watch(httpProvider);
  return TransactionRepositoryImpl(httpService);
});
