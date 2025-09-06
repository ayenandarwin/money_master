import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:money_manager_app/utils/api.dart';

import '../../../domain/state/api_state.dart';
import '../../data/storage/secure_storage.dart';

abstract class HttpService {
  Future<Map<String, String>> getHeaders();

  Future<ApiState> get(String endpoint, {Map<String, dynamic>? queryParameters, Object? body});

  Future<dynamic> post(String endpoint, {Map<String, dynamic>? queryParameters, Object? body});

  Future<dynamic> delete(String endUrl, {Map<String, dynamic>? params, Object? body});

  Future<dynamic> put(String endUrl, {Map<String, dynamic>? params, Object? body});
}

class DioHttpService extends HttpService {
  DioHttpService({Dio? dio}) {
    _dio = dio ?? Dio();

    setOptions();
  }

  late final Dio _dio;

  BaseOptions get baseOption =>
      BaseOptions(baseUrl: APIURL.mainUrl, connectTimeout: const Duration(seconds: 20));

  @override
  Future<Map<String, String>> getHeaders() async {
    return {
      'accept': 'application/json',
      "content-type": "application/json",
      "Authorization": "Bearer ${await MySecureStorage.shared.readValue("token")}",
    };
  }

  setOptions() async {
    _dio.options = baseOption;
    _dio.options.headers = await getHeaders();
  }

  @override
  Future<ApiState> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Object? body,
  }) async {
    _dio.options.headers = await getHeaders();
    log("DIO HEADER : ${_dio.options.headers}");
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParameters, data: body);

      if (response.statusCode == 200) {
        return SuccessState(response.data);
      } else {
        return ErrorState(response.data, ErrorType.unknown);
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final response = e.response;

        return ErrorState(response!.data, codeToType(response.statusCode));
      }
      if (e.error.toString().contains("SocketException")) {
        return NetworkState();
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        return ConnectionTimeOut();
      }
      throw Exception(e.toString());
    }
  }

  @override
  Future<ApiState> post(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Object? body,
  }) async {
    // try {
    final response = await _dio.post(endpoint, data: body, queryParameters: queryParameters);
    print("Post Method : ${response}");

    if (response.statusCode == 200) {
      return SuccessState(response.data);
    }
    if (response.statusCode == 400) {
      final a = response;
      return ErrorState(a.data, codeToType(response.statusCode));
    } else {
      return ErrorState(response.data, codeToType(response.statusCode));
    }
    /*} on DioException catch (e) {

      if(e.response?.statusCode == 400){
        print("HEllo ..... : ${e.response?.data}");
        final response = e.response;
        return ErrorState(response!.data, codeToType(response.statusCode));
      }
      if (e.response != null) {
        final response = e.response;
        return ErrorState(response!.data, codeToType(response.statusCode));
      }
      if (e.error.toString().contains("SocketException")) {
        return NetworkState();
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        return ConnectionTimeOut();
      }
      throw Exception(e.toString());
    }*/
  }

  @override
  Future<ApiState> delete(String endpoint, {Map<String, dynamic>? params, Object? body}) async {
    _dio.options.headers = await getHeaders();

    final response = await _dio.delete(endpoint, queryParameters: params, data: body);
    switch (response.statusCode) {
      case 200:
        return SuccessState(response.data);
      default:
        return ErrorState(response.data, codeToType(response.statusCode));
    }
  }

  @override
  Future<ApiState> put(String endpoint, {Map<String, dynamic>? params, Object? body}) async {
    _dio.options.headers = await getHeaders();
    //try {
    final response = await _dio.put(endpoint, queryParameters: params, data: body);
    switch (response.statusCode) {
      case 200:
        return SuccessState(response.data);
      default:
        return ErrorState(response.data, codeToType(response.statusCode));
    }
  }

  /*on DioException catch (e) {
      Log.debug("Exception $e");
      Log.debug(e.response?.data);
      return Failure(ServerException(handleDioError(e), e.response?.statusCode));
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }*/
}
