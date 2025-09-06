import 'api_state.dart';
import 'data_type.dart';

abstract class InfiniteState<T> extends DataType {
  final List<T>? data;

  const InfiniteState(this.data);
}

class InfiniteInitial<T> extends InfiniteState<T> {
  InfiniteInitial() : super([]);
}

class InfiniteLoading<T> extends InfiniteState<T> {
  InfiniteLoading() : super([]);
}

class InfiniteSuccess<T> extends InfiniteState<T> {
  final List<T>? data;

  final PageState? page;
  final int? totalPage;

  const InfiniteSuccess({this.data, this.page, this.totalPage}) : super(data);
}

class InfiniteError<T> extends InfiniteState<T> {
  final dynamic error;
  final ErrorType errorType;

  InfiniteError(this.error, this.errorType) : super([]);
}

class InfiniteNetwork<T> extends InfiniteState<T> {
  InfiniteNetwork() : super([]);
}

class InfiniteConnectionTimeOut<T> extends InfiniteState<T> {
  InfiniteConnectionTimeOut() : super([]);
}

class InfiniteOther<T> extends InfiniteState<T> {
  final dynamic other;

  InfiniteOther(this.other) : super([]);
}

// Page State
abstract class PageState {}

class PageLoaded extends PageState {}

class PageLoadMore extends PageState {}

class PageNoMore extends PageState {}
