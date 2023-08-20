import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PickDateWidget extends StatelessWidget {
  const PickDateWidget({super.key, required this.dateText, required this.changeDate, this.minDate, this.maxDate});
  final RxString dateText;
  final Function changeDate;
  final DateTime? minDate;
  final DateTime? maxDate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // quitar focus y teclado
        Get.focusScope!.unfocus();
        showDatePicker(
          // ponerlo en español
          locale: const Locale('es', 'ES'),
          context: context,
          initialDate: minDate ?? DateTime.now(),
          firstDate: minDate ?? DateTime(2018),
          lastDate: maxDate ?? DateTime(2030),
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
          color: Get.theme.colorScheme.onBackground,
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
