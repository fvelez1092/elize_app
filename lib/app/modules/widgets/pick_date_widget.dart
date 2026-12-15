import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PickDateWidget extends StatelessWidget {
  const PickDateWidget(
      {super.key, required this.dateText, required this.changeDate, this.minDate, this.maxDate, this.currentDate});
  final RxString dateText;
  final Function changeDate;
  final DateTime? minDate;
  final DateTime? maxDate;
  final DateTime? currentDate;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return GestureDetector(
      onTap: () async {
        // quitar focus y teclado
        Get.focusScope!.unfocus();
        showDatePicker(
          // ponerlo en español
          // locale: const Locale('es', 'ES'),
          context: context,
          initialDate: currentDate ?? DateTime.now(),
          firstDate: minDate ??
              currentDate?.subtract(const Duration(days: 365)) ??
              DateTime.now().subtract(const Duration(days: 365)),
          lastDate:
              maxDate ?? currentDate?.add(const Duration(days: 365)) ?? DateTime.now().add(const Duration(days: 365)),
        ).then((value) {
          dateText.value = value?.toString().split(" ")[0] ?? dateText.value;
          changeDate(value);
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 45,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.onInverseSurface,
        ),
        alignment: Alignment.centerLeft,
        child: Obx(
          () => Text(dateText.value,
              style: TextStyle(
                  fontSize: Get.height < 750 ? 16 : 18,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.primaryContainer)),
        ),
      ),
    );
  }
}
