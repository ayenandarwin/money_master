import 'package:flutter/material.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class InfiniteListWidget<T> extends StatelessWidget {
  final RefreshController refreshController;
  final Function()? onRefresh;
  final Function()? onLoading;
  final bool enablePullDown;
  final bool enablePullUp;
  final List<T> items;
  final Widget Function(T, int index) itemWidget;

  const InfiniteListWidget({
    super.key,
    required this.refreshController,
    this.onRefresh,
    this.onLoading,
    this.enablePullDown = true,
    this.enablePullUp = false,
    required this.items,
    required this.itemWidget,
  });

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: refreshController,
      onRefresh: onRefresh,
      onLoading: onLoading,
      enablePullUp: enablePullUp,
      enablePullDown: enablePullDown,
      child: items.isEmpty ? const Center(child: Text("Data is empty")): ListView.builder(
        itemCount: items.length,
        shrinkWrap: false,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return itemWidget(items[index], index);
        },
      ),
    );
  }
}
