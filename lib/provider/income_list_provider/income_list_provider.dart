import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/domain/models/income_data_model.dart';

import '../../data/repository/income_expanse_repo/income_expanse_repo.dart';
import '../../domain/state/api_state.dart';
import '../../domain/state/infinite_response.dart';
import '../../domain/state/infinite_state.dart';

class IncomeListProvider extends StateNotifier<InfiniteState<IncomeData>> {
  IncomeListProvider(IncomeExpandRepository incomeExpandRepo)
    : incomeExpandRepository = incomeExpandRepo,
      super(InfiniteInitial<IncomeData>()) {
    getAllIncome();
  }

  late final IncomeExpandRepository incomeExpandRepository;
  int _page = 1;
  int? _totalPage = 0;

  Future<void> getAllIncome() async {
    _page = 1;
    state = InfiniteLoading<IncomeData>();
    final response = await incomeExpandRepository.getAllIncome("/incomes", params: {"page": _page});
    if (mounted) {
      if (response is SuccessState) {
        final news = _parseList(response.data['data'] as List<dynamic>);
        InfiniteResponse<IncomeData> infiniteResponse = InfiniteResponse.fromJson(
          response.data,
          data: news,
        );

        _totalPage = infiniteResponse.meta?.total;
        print(".............Page................ ${_totalPage}");
        state = InfiniteSuccess<IncomeData>(data: news, page: PageLoaded());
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

  Future<void> loadMoreIncome() async {
    _page++;
    if (_page <= _totalPage!) {
      final response = await incomeExpandRepository.getAllIncome(
        "/incomes",
        params: {"page": _page},
      );
      if (response is SuccessState) {
        final newsList = _parseList(response.data['data'] as List<dynamic>);
        InfiniteResponse<IncomeData> loadMoreData = InfiniteResponse.fromJson(
          response.data,
          data: newsList,
        );

        state = InfiniteSuccess<IncomeData>(
          data: state.data!..addAll(loadMoreData.data!),
          page: PageLoadMore(),
          totalPage: loadMoreData.meta!.total,
        );
      } else if (response is ErrorState) {
        state = InfiniteError<IncomeData>(response.error, ErrorType.unknown);
      } else if (response is ConnectionTimeOut) {
        state = InfiniteConnectionTimeOut();
      } else {
        state = InfiniteError<IncomeData>("Something went wrong!", ErrorType.unknown);
      }
    } else {
      log("Hi", name: "No More");
      state = InfiniteSuccess<IncomeData>(
        data: state.data,
        page: PageNoMore(),
        totalPage: _totalPage,
      );
    }
  }

  List<IncomeData> _parseList(List<dynamic> data) {
    return List.from(data).map((dynamic e) => IncomeData.fromJson(e)).toList();
  }
}
