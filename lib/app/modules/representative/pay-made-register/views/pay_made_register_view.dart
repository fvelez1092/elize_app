import 'package:elize/app/modules/representative/collecting/widgets/state_pay_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/pay_made_register_controller.dart';

class PayMadeRegisterView extends GetView<PayMadeRegisterController> {
  PayMadeRegisterView({super.key});
  final stileTextBasic = TextStyle(
      fontSize: Get.height < 700
          ? 13
          : Get.height < 750
              ? 14
              : 15,
      fontWeight: FontWeight.w400,
      color: Get.theme.colorScheme.onPrimary);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          children: [
            MyAppBarWidget(
                text: "Detalle del pago", onPressedBack: () => Get.back()),
            // const SizedBox(height: 15),
            Expanded(
              child: BodyWidget(
                children: [
                  ContainerSectionWidget(children: [
                    StatePayWidget(madePayment: controller.madePayment),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Movimiento #${controller.madePayment.numero}",
                      style: stileTextBasic.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: Get.height < 700
                              ? 15
                              : Get.height < 750
                                  ? 16
                                  : 17),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      // DateFormat('dd/MM/yyyy hh:mm')
                      //     .format(controller.madePayment.fechaMovimiento),
                      "${mapDays[controller.madePayment.fechaMovimiento.weekday]!.toLowerCase()} ${controller.madePayment.fechaMovimiento.day} de ${mapMonths[controller.madePayment.fechaMovimiento.month]} del ${controller.madePayment.fechaMovimiento.year}, ${DateFormat("HH:mm:ss ").format(controller.madePayment.fechaMovimiento)}",
                      style: stileTextBasic,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Cliente:",
                      style: stileTextBasic,
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      controller.madePayment.cliente,
                      style: stileTextBasic.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: Get.height < 700
                              ? 15
                              : Get.height < 750
                                  ? 16
                                  : 17),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      controller.madePayment.cursoParalelo,
                      style: stileTextBasic,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Realizado por:",
                      style: stileTextBasic,
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      controller.madePayment.auditor,
                      style: stileTextBasic.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: Get.height < 700
                              ? 15
                              : Get.height < 750
                                  ? 16
                                  : 17),
                    ),
                    if (controller.madePayment.datosFacturacion != null)
                      const SizedBox(
                        height: 8,
                      ),
                    if (controller.madePayment.datosFacturacion != null)
                      Text(
                        "Datos de facturación:",
                        style: stileTextBasic,
                      ),
                    const SizedBox(
                      height: 4,
                    ),
                    if (controller.madePayment.datosFacturacion != null)
                      Text(
                        "${controller.madePayment.datosFacturacion!.nombres} ${controller.madePayment.datosFacturacion!.apellidoPaterno} ${controller.madePayment.datosFacturacion!.apellidoMaterno}",
                        style: stileTextBasic.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: Get.height < 700
                                ? 14
                                : Get.height < 750
                                    ? 15
                                    : 16),
                      ),
                    if (controller.madePayment.datosFacturacion != null)
                      const SizedBox(
                        height: 4,
                      ),
                    if (controller.madePayment.datosFacturacion != null)
                      Text(controller.madePayment.datosFacturacion!.correo,
                          style: stileTextBasic),
                    const SizedBox(height: 15),
                    main(),
                    Container(
                      height: 55,
                      decoration: const BoxDecoration(
                        color: Color(0xffEBECF0),
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Text("Total",
                              style: stileTextBasic.copyWith(
                                  fontWeight: FontWeight.w800, fontSize: 17)),
                          const Spacer(),
                          Text(
                              "\$${double.parse(controller.madePayment.total).toStringAsFixed(2)}",
                              style: stileTextBasic.copyWith(
                                  fontWeight: FontWeight.w800, fontSize: 18)),
                        ],
                      ),
                    )
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container main() {
    return Container(
      // height: 100,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xffF0F3FC),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10), topRight: Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Productos", style: stileTextBasic.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          // linea entrecortada de izq a derecha
          SizedBox(
            height: 1,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...products(),
          Text(
            "Detalle de pago",
            style: stileTextBasic.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 1,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ),
          const SizedBox(height: 4),
          otherItems("Subtotal", "\$${controller.subTotal.toStringAsFixed(2)}"),
          const SizedBox(height: 4),
          otherItems("Iva", "\$${0.0.toStringAsFixed(2)}"),

          const SizedBox(height: 4),
          otherItems(
              "Descuento", "\$${controller.disscount.toStringAsFixed(2)}"),
        ],
      ),
    );
  }

  Row otherItems(String text, String value) {
    return Row(
      children: [
        Text(text, style: stileTextBasic),
        const Spacer(),
        Text(value,
            style: stileTextBasic.copyWith(fontWeight: FontWeight.w800)),
      ],
    );
  }

  List<Padding> products() {
    return controller.madePayment.movimientoDetalle
        .map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        e.producto,
                        style: stileTextBasic.copyWith(
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      "\$${e.deuda.toStringAsFixed(2)}",
                      style:
                          stileTextBasic.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  "${DateFormat('dd MMM').format(e.fechaInicio)} al ${DateFormat('dd MMM').format(e.fechaFin)}",
                  style: stileTextBasic.copyWith(
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 14),
                ),
              ],
            ),
          ),
        )
        .toList();
  }
}
