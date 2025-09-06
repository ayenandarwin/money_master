import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/state/api_state.dart';
import '../../../service/http_service/http_provider.dart';
import '../../../service/http_service/http_service.dart';

abstract class IncomeExpandRepository {
  Future<ApiState> createIncome(String endPoint, Object? body);

  Future<ApiState> updateIncome(String endPoint, Object? body);

  Future<ApiState> deleteIncome(String endPoint);

  Future<ApiState> detailIncome(String endPoint, {Map<String, dynamic>? params});

  Future<ApiState> getAllIncome(String endPoint, {Map<String, dynamic>? params});

  Future<ApiState> createExpanse(String endPoint, Object? body);

  Future<ApiState> updateExpanse(String endPoint, Object? body);

  Future<ApiState> deleteExpanse(String endPoint);

  Future<ApiState> detailExpanse(String endPoint, {Map<String, dynamic>? params});

  Future<ApiState> getAllExpanse(String endPoint, {Map<String, dynamic>? params});
}

class IncomeExpanseRepositoryImpl implements IncomeExpandRepository {
  late final HttpService _httpService;

  IncomeExpanseRepositoryImpl(this._httpService);

  @override
  Future<ApiState> createIncome(String endPoint, Object? body) async {
    final response = await _httpService.post(endPoint, body: body);
    log("createIncome  Response...... $response");
    if (response is ErrorState) {
      log("createIncome State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> createExpanse(String endPoint, Object? body) async {
    final response = await _httpService.post(endPoint, body: body);
    log("createExpanse  Response...... $response");
    if (response is ErrorState) {
      log("createExpanse State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> deleteExpanse(String endPoint) async {
    final response = await _httpService.delete(endPoint);
    log("deleteExpanse  Response...... $response");
    if (response is ErrorState) {
      log("deleteExpanse State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> deleteIncome(String endPoint) async {
    final response = await _httpService.delete(endPoint);
    log("deleteIncome  Response...... $response");
    if (response is ErrorState) {
      log("deleteIncome State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> updateExpanse(String endPoint, Object? body) {
    // TODO: implement updateExpanse
    throw UnimplementedError();
  }

  @override
  Future<ApiState> updateIncome(String endPoint, Object? body) {
    // TODO: implement updateIncome
    throw UnimplementedError();
  }

  @override
  Future<ApiState> detailExpanse(String endPoint, {Map<String, dynamic>? params}) async {
    final response = await _httpService.get(endPoint, queryParameters: params);
    log("detailExpanse  Response...... $response");
    if (response is ErrorState) {
      log("detailExpanse State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> detailIncome(String endPoint, {Map<String, dynamic>? params}) async {
    final response = await _httpService.get(endPoint, queryParameters: params);
    log("detailIncome  Response...... $response");
    if (response is ErrorState) {
      log("detailIncome State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> getAllExpanse(String endPoint, {Map<String, dynamic>? params}) async {
    final response = await _httpService.get(endPoint, queryParameters: params);
    log("getAllExpanse  Response...... $response");
    if (response is ErrorState) {
      log("getAllExpanse State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }

  @override
  Future<ApiState> getAllIncome(String endPoint, {Map<String, dynamic>? params}) async {
    final response = await _httpService.get(endPoint, queryParameters: params);
    log("getAllIncome  Response...... $response");
    if (response is ErrorState) {
      log("getAllIncome State...... ${response.error}");
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final incomeExpanseRepositoryProvider = Provider<IncomeExpanseRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);
  return IncomeExpanseRepositoryImpl(httpService);
});
