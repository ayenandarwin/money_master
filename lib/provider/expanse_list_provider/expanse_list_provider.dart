import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/domain/models/expanse_data_model.dart';

import '../../data/repository/income_expanse_repo/income_expanse_repo.dart';
import '../../domain/state/api_state.dart';
import '../../domain/state/infinite_response.dart';
import '../../domain/state/infinite_state.dart';

class ExpanseListProvider extends StateNotifier<InfiniteState<ExpanseData>> {
  ExpanseListProvider(IncomeExpandRepository incomeExpandRepo)
    : incomeExpandRepository = incomeExpandRepo,
      super(InfiniteInitial<ExpanseData>()) {
    getAllExpanse();
  }

  late final IncomeExpandRepository incomeExpandRepository;
  int _page = 1;
  int? _totalPage = 0;

  Future<void> getAllExpanse() async {
    _page = 1;
    state = InfiniteLoading<ExpanseData>();
    final response = await incomeExpandRepository.getAllExpanse(
      "/expenses",
      params: {"page": _page},
    );
    if (mounted) {
      if (response is SuccessState) {
        final news = _parseList(response.data['data'] as List<dynamic>);
        InfiniteResponse<ExpanseData> infiniteResponse = InfiniteResponse.fromJson(
          response.data,
          data: news,
        );

        _totalPage = infiniteResponse.meta?.total;
        print(".............Page................ ${_totalPage}");
        state = InfiniteSuccess<ExpanseData>(data: news, page: PageLoaded());
      } else if (response is NetworkState) {
        state = InfiniteNetwork();
      } else if (response is ConnectionTimeOut) {
        state = InfiniteConnectionTimeOut();
      } else if (response is ErrorState) {
        state = InfiniteError(response.error, ErrorType.unknown);
      } else {
        state = InfiniteError("Something Wrong", ErrorType.unknown);
      }
    }
  }

  //

  Future<void> loadMoreExpanse() async {
    _page++;
    if (_page <= _totalPage!) {
      final response = await incomeExpandRepository.getAllExpanse(
        "/expenses",
        params: {"page": _page},
      );
      if (response is SuccessState) {
        final newsList = _parseList(response.data['data'] as List<dynamic>);
        InfiniteResponse<ExpanseData> loadMoreData = InfiniteResponse.fromJson(
          response.data,
          data: newsList,
        );

        state = InfiniteSuccess<ExpanseData>(
          data: state.data!..addAll(loadMoreData.data!),
          page: PageLoadMore(),
          totalPage: loadMoreData.meta!.total,
        );
      } else if (response is ErrorState) {
        state = InfiniteError<ExpanseData>(response.error, ErrorType.unknown);
      } else if (response is ConnectionTimeOut) {
        state = InfiniteConnectionTimeOut();
      } else {
        state = InfiniteError<ExpanseData>("Something went wrong!", ErrorType.unknown);
      }
    } else {
      log("Hi", name: "No More");
      state = InfiniteSuccess<ExpanseData>(
        data: state.data,
        page: PageNoMore(),
        totalPage: _totalPage,
      );
    }
  }

  List<ExpanseData> _parseList(List<dynamic> data) {
    return List.from(data).map((dynamic e) => ExpanseData.fromJson(e)).toList();
  }
}
