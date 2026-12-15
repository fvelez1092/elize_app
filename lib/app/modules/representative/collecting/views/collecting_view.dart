import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/representative/collecting/widgets/card_made_pay_widget.dart';
import 'package:elize/app/modules/representative/collecting/widgets/card_pay_widget.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
// import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/collecting_controller.dart';

class CollectingView extends GetView<CollectingController> {
  final indexTAb = 0.obs;

  CollectingView({super.key});
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            // SizedBox(
            //   height: MediaQuery.of(context).padding.top,
            //   // color: Get.theme.colorScheme.surface,
            // ),
            MyAppBarWidget(
              text: "Mi billetera",
              onPressedBack: Get.back,
            ),
            Expanded(
              child: RefreshIndicator(
                // controller: controller.refreshController,
                onRefresh: controller.refresPage,
                child: BodyWidget(children: [
                  Obx(
                    () => Text(
                      indexTAb.value == 0
                          ? "Deuda con retraso de pago"
                          : "Total pagado",
                      style: TextStyle(
                          fontSize: Get.height < 700 ? 12 : 14,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => Text(
                            indexTAb.value == 0
                                ? "\$${controller.totalExpiredWallet}"
                                : "\$${controller.totalPayMade}",
                            style: TextStyle(
                                fontSize: Get.height < 700
                                    ? 27
                                    : Get.height < 750
                                        ? 32
                                        : 35,
                                fontWeight: FontWeight.w800,
                                color: Get.theme.colorScheme.primaryContainer)),
                      ),
                      // usd
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0, left: 5),
                        child: Text("USD",
                            style: TextStyle(
                                fontSize: Get.height < 750 ? 6 : 8,
                                fontWeight: FontWeight.w800,
                                color: Get.theme.colorScheme.primaryContainer)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SelectTabWidget(
                    isFirstActivate: indexTAb,
                    glassStyle: true,
                    items: const ["Rubros pendientes", "Pagos realizados"],
                  ),
                  const SizedBox(height: 5),
                  Obx(
                    () => indexTAb.value == 0
                        ? controller.isLoading.value && controller.data == null
                            ? const Center(child: CircularProgressIndicator())
                            : controller.data == null ||
                                    controller.data!.productos.isEmpty
                                ? Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: const DontDataWidget(
                                      svgDir: 'assets/svgs/bank-card.svg',
                                      textTitle: "Estás al día",
                                      textSubtitle:
                                          "¡Genial!, no tienes deudas pendientes por pagar.",
                                      // height: Get.height < 750 ? 70 : 80,
                                      // width: Get.height < 750 ? 70 : 80,
                                    ),
                                  )
                                : _payP()
                        : controller.isLoading2.value &&
                                controller.madePayment == null
                            ? const Center(child: CircularProgressIndicator())
                            : controller.madePayment == null ||
                                    controller.madePayment!.isEmpty
                                ? Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: const DontDataWidget(
                                      svgDir: 'assets/svgs/bill-receipt.svg',
                                      textTitle: "Sin pagos realizados",
                                      textSubtitle:
                                          "¡Aún no has realizado pagos!",
                                      // height: Get.height < 750 ? 70 : 80,
                                      // width: Get.height < 750 ? 70 : 80,
                                    ),
                                  )
                                : _payR(),
                  ),
                ]),
              ),
            ),
            Obx(
              () => controller.pays.isNotEmpty && indexTAb.value == 0
                  ? myFloatinButton()
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _payR() {
    return Column(
      children: [
        ...controller.madePayment!.map((e) {
          return ContainerSectionWidget(
              margin: const EdgeInsets.symmetric(vertical: 5),
              padding: const EdgeInsets.all(0),
              children: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.payMadeRegister, arguments: e);
                  },
                  child: CardMadePayWidget(madePayment: e),
                ),
              ]);
        }),
        const SizedBox(height: 55),
      ],
    );
  }

  Container myFloatinButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            Get.theme.colorScheme.primary,
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        onPressed: () {
          // quita el focus de los textfield
          Get.focusScope!.unfocus();
          Get.toNamed(Routes.payDetail);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
                "\$${valorParseado(controller.pays.values.map((e) => e).reduce((value, element) => value + element))}",
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 17
                        : Get.height < 750
                            ? 20
                            : 24,
                    fontWeight: FontWeight.w900,
                    color: Get.theme.colorScheme.surface)),
            Row(
              children: [
                Text(
                  "Registrar",
                  style: TextStyle(
                      color: Get.theme.colorScheme.surface,
                      fontSize: Get.height < 700
                          ? 14
                          : Get.height < 750
                              ? 16
                              : 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 15),
                Icon(
                  Icons.arrow_forward,
                  color: Get.theme.colorScheme.surface,
                  size: Get.height < 750 ? 19 : 22,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Column _payP() {
    return Column(
      children: [
        ...controller.data!.productos
            // .where((element) => element.estado == "PENDIENTE" || element.estado == "ABONADO")
            .map((e) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: CardGenericWidget(
              isExpanded: true,
              padding: const EdgeInsets.all(0),
              child: CardPayWidget(
                totalPay: controller.pays,
                producto: e,
              ),
            ),
          );
        }),
        const SizedBox(height: 55),
      ],
    );
  }
}
