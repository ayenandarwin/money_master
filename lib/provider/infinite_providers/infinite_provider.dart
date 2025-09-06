import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/data/repository/infinite_repo.dart';

import '../../domain/models/infinite_model.dart';
import '../../domain/state/api_state.dart';
import '../../domain/state/infinite_state.dart';

class InfiniteProvider extends StateNotifier<InfiniteState<InfiniteModel>> {
  InfiniteProvider(InfiniteRepository infiniteRepo)
    : infiniteRepository = infiniteRepo,
      super(InfiniteInitial());

  late final InfiniteRepository infiniteRepository;
  int _page = 1;
  int? _totalPage = 0;

  Future<void> fetchData({Map<String, dynamic>? param, Map<String, dynamic>? body}) async {
    state = InfiniteLoading();
    final response = await infiniteRepository.fetchData("url", params: param, body: body);
    print("Infinite State is .............. : $response");
    if (mounted) {
      if (response is SuccessState) {
        final responseData = await compute(_parseList, response.data['data'] as List<dynamic>);
        int? totalPageFromApi = response.data["pagination"]["total_pages"];
        _totalPage = totalPageFromApi;
        state = InfiniteSuccess<InfiniteModel>(
          data: responseData,
          page: PageLoaded(),
          totalPage: totalPageFromApi,
        );
      } else if (response is ErrorState) {
        state = InfiniteError(response.error, response.errorType);
      } else if (response is ConnectionTimeOut) {
        state = InfiniteConnectionTimeOut();
      } else if (response is NetworkState) {
        state = InfiniteNetwork();
      } else {
        state = InfiniteError("Something went wrong", ErrorType.unknown);
      }
    }
  }

  Future<void> fetchLodeMorePodcasts({
    Map<String, dynamic>? param,
    Map<String, dynamic>? body,
  }) async {
    _page++;
    if (body == null) {
      body = {"pageno": _page};
    } else {
      body["pageno"] = _page;
    }
    if (_page <= _totalPage!) {
      final response = await infiniteRepository.fetchData("url", params: param, body: body);
      if (response is SuccessState) {
        final responseData = await compute(_parseList, response.data['data'] as List<dynamic>);
        //
        int? totalPageFromApi = response.data["pagination"]["total_pages"];
        //
        state = InfiniteSuccess<InfiniteModel>(
          data: state.data?..addAll(responseData!),
          page: PageLoadMore(),
          totalPage: totalPageFromApi,
        );
      } else if (response is ErrorState) {
        state = InfiniteError<InfiniteModel>(response.error, ErrorType.unknown);
      } else {
        state = InfiniteError<InfiniteModel>("Something went wrong!", ErrorType.unknown);
      }
    } else {
      log("Hi", name: "No More");
      state = InfiniteSuccess(data: state.data, page: PageNoMore(), totalPage: _totalPage);
    }
  }
}

/// Need to be top-level function for compute method.
List<InfiniteModel>? _parseList(List<dynamic> data) {
  return List.from(data).map((dynamic e) => InfiniteModel.fromJson(e)).toList();
}
