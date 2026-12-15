import 'package:elize/app/modules/personal/widgets/period_partial_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyInfoPersonalWidget extends StatelessWidget {
  const MyInfoPersonalWidget({
    super.key,
    required this.selectedPartial,
    required this.loadingActivePartial,
  });

  final RxBool loadingActivePartial;
  final RxString selectedPartial;

  @override
  Widget build(BuildContext context) => Column(children: [
        SizedBox(height: Get.height < 750 ? 12 : 15),
        PeriodPartialWidget(
            selectedPartial: selectedPartial, isLoading: loadingActivePartial),
      ]);
}
