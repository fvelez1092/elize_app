import 'package:elize/app/modules/collecting/widgets/card_pay_widget.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/collecting_controller.dart';

class CollectingView extends GetView<CollectingController> {
  final payPending = 1.obs;

  CollectingView({super.key});
  @override
  Widget build(BuildContext context) {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchProducts,
      child: BodyWidget(children: [
        const SizedBox(height: 10),
        const Text(
          "Deuda con retraso de pago",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("\$90.00",
                style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w800,
                    color: ColorsApp.negroTitles)),
            // usd
            Padding(
              padding: EdgeInsets.only(top: 8.0, left: 5),
              child: Text("USD",
                  style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                      color: ColorsApp.negroTitles)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SelectTabWidget(
          isFirstActivate: payPending,
          items: const ["Pendientes", "Pagados"],
        ),
        const SizedBox(height: 5),
        Obx(() => payPending.value == 0
            ? controller.data == null
                ? const Center(child: CircularProgressIndicator())
                : _payP()
            : const SizedBox())
      ]),
    );
  }

  Column _payP() {
    return Column(
      children: [
        ...controller.data!.productosCliente.map((e) {
          return ContainerSectionWidget(
              margin: const EdgeInsets.symmetric(vertical: 5),
              padding: const EdgeInsets.all(0),
              children: [
                CardPayWidget(
                  totalPay: controller.totalPay,
                  producto: e,
                ),
              ]);
        }).toList(),
        // ContainerSectionWidget(children: [

        //   // const SizedBox(height: 10),
        //   if (controller.isLoading.value)
        //     const Center(child: CircularProgressIndicator())
        //   else
        //     ...controller.data!.productosCliente.map((e) {
        //       return CardPayWidget(
        //         totalPay: controller.totalPay,
        //         producto: e,
        //       );
        //     }).toList(),
        // ]),
      ],
    );
  }
}
