import 'package:flutter/material.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key, required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
            children:
                // put space between items
                items.map((e) {
          final index = items.indexOf(e);
          return index == items.length - 1 ? e : wrapContainerWithMarginRigth(e);
        }).toList()),
      ),
    );
  }
}

Container wrapContainerWithMarginRigth(Widget child) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    child: child,
  );
}
