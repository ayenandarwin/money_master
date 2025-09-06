import 'package:flutter/material.dart';

class AddTransactionItemsGrid<T> extends StatelessWidget {
  const AddTransactionItemsGrid({super.key, required this.items, required this.itemWidget});

  final List<T> items;
  final Widget Function(T, int index) itemWidget;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // 4 items per row
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8, // Adjust aspect ratio for better spacing
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return items.isEmpty
            ? const Center(child: Text("Data is empty"))
            : itemWidget(items[index], index);
      },
    );
  }
}
