import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/bank_response_model.dart';
import 'package:elize/app/data/models/payment_type_response_model.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/pay_register_controller.dart';

class PayRegisterView extends GetView<PayRegisterController> {
  final stileTextBasic = TextStyle(
      fontSize: GlobalMemory.to.height < 750 ? 13 : 15,
      fontWeight: FontWeight.w400,
      color: Get.theme.colorScheme.onPrimary);

  PayRegisterView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async => !controller.isLoading.value,
        child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyAppBarWidget(
                text: "Registro pago",
                onPressedBack: () {
                  if (controller.isLoading.value) return;
                  Get.back();
                },
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(
                  children: [
                    ContainerSectionWidget(children: [
                      Text(
                        "Tipo de pago",
                        style: stileTextBasic,
                      ),
                      drowpDown(controller.valueTypePay, controller.typePay,
                          PaymentType),
                      SizedBox(height: GlobalMemory.to.height < 750 ? 12 : 15),
                      Text(
                        "Entidad bancaria",
                        style: stileTextBasic,
                      ),
                      drowpDown(
                          controller.valueBanc, controller.banksEntity, Bank),
                      SizedBox(height: GlobalMemory.to.height < 750 ? 12 : 15),
                      Text(
                        "Código del comprobante",
                        style: stileTextBasic,
                      ),
                      textField(controller.codeComprobante, "Código"),
                      SizedBox(height: GlobalMemory.to.height < 750 ? 12 : 15),
                      Text(
                        "Fecha de pago",
                        style: stileTextBasic,
                      ),
                      pickerDate(context),
                      SizedBox(height: GlobalMemory.to.height < 750 ? 12 : 15),
                      Text(
                        "Comprobante adjunto",
                        style: stileTextBasic,
                      ),
                      boxFile(),
                      Obx(() => controller.nameFile.value.isNotEmpty
                          ? Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        color:
                                            Get.theme.colorScheme.onBackground),
                                    child: Text(controller.nameFile.value),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                CircleAvatar(
                                  backgroundColor: Colors.red,
                                  child: IconButton(
                                      onPressed: () => controller.deleteFile(),
                                      icon: Icon(
                                        Icons.delete,
                                        color: Get.theme.colorScheme.surface,
                                      )),
                                )
                              ],
                            )
                          : const SizedBox.shrink()),
                    ]),
                  ],
                ),
              ),
              myFloatinButton(),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector pickerDate(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // quitar focus y teclado
        Get.focusScope!.unfocus();
        showDatePicker(
          // ponerlo en español
          // locale: const Locale('es', 'ES'),

          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2018),
          lastDate: DateTime(2030),
        ).then((value) {
          controller.dateText.value =
              value?.toString().split(" ")[0] ?? controller.dateText.value;
          controller.datePay = value ?? controller.datePay;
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
          () => Text(controller.dateText.value,
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 16 : 18,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.primaryContainer)),
        ),
      ),
    );
  }

  GestureDetector boxFile() {
    return GestureDetector(
      onTap: controller.pickFiles,
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          margin: const EdgeInsets.symmetric(vertical: 10),
          height: 40,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Get.theme.colorScheme.onSurface,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Añadir comprobante",
                style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 14 : 16,
                    fontWeight: FontWeight.w700,
                    color: Get.theme.colorScheme.surface,
                    height: 1),
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.camera_alt,
                color: Get.theme.colorScheme.surface,
                size: 20,
              )
            ],
          )),
    );
  }

  Widget textField(TextEditingController controller, String label) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 45,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.onBackground,
        ),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
            labelStyle: TextStyle(
                color: Get.theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600),
          ),
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 16 : 18,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.primaryContainer),
        ));
  }

  Widget drowpDown(RxString selected, List list, Type type) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.onBackground,
        ),
        child: list.isNotEmpty
            ? DropdownButtonHideUnderline(
                child: DropdownButton(
                  isExpanded: true,
                  value: selected.value,
                  onChanged: (value) {
                    selected.value = value as String;
                  },
                  items: list.map((e) {
                    return DropdownMenuItem(
                      value: list.indexOf(e).toString(),
                      child: Text(
                        type == Bank ? e.nombre : e.tipo,
                        style: TextStyle(
                            color: Get.theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w600),
                      ),
                    );
                  }).toList(),
                ),
              )
            : const Center(
                child: CircularProgressIndicator.adaptive(
                strokeWidth: 2,
              )),
      ),
    );
  }

  Container myFloatinButton() {
    return Container(
      // padding: const EdgeInsets.symmetric(horizontal: 15),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      height: 50,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(
            Get.theme.colorScheme.primary,
          ),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        onPressed: () {
          // quita el focus de los textfield
          Get.focusScope!.unfocus();
          controller.registerPay();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text(
            //     "${valorParseado(controller.pays.values.map((e) => e).reduce((value, element) => value + element))} USD",
            //     style: TextStyle(
            //         fontSize: 20,
            //         fontWeight: FontWeight.w900,
            //         color: Get.theme.colorScheme.surface)),
            Text(
              "Enviar",
              style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontSize: GlobalMemory.to.height < 750 ? 16 : 18,
                  fontWeight: FontWeight.bold),
            ),
            Icon(
              Icons.arrow_forward_rounded,
              color: Get.theme.colorScheme.surface,
            )
          ],
        ),
      ),
    );
  }
}
