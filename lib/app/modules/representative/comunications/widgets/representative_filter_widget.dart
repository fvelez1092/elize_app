import 'package:flutter/material.dart';

class RepresentativeFilterWidget extends StatelessWidget {
  const RepresentativeFilterWidget(
      {super.key, required this.items, this.isReactive = false});
  final bool isReactive;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        // child: wrapObx(),
        child: Row(
          children:
              // put space between items
              items.map((e) {
            final index = items.indexOf(e);
            return index == items.length - 1
                ? e
                : wrapContainerWithMarginRigth(e);
          }).toList(),
        ),
      ),
    );
  }

  // Widget wrapObx() {
  //   var child = Row(
  //     children:
  //         // put space between items
  //         items.map((e) {
  //       final index = items.indexOf(e);
  //       return index == items.length - 1 ? e : wrapContainerWithMarginRigth(e);
  //     }).toList(),
  //   );
  //   return isReactive ? Obx(() => child) : child;
  // }
}

Container wrapContainerWithMarginRigth(Widget child) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    child: child,
  );
}
