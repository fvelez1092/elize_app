import 'package:elize/app/data/models/representative/collecting_response_model.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/pay_detail_controller.dart';

class PayDetailView extends GetView<PayDetailController> {
  const PayDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var stileTextBasic = TextStyle(
        fontSize: Get.height < 750 ? 13 : 15,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onPrimary);
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.inverseSurface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyAppBarWidget(
              text: "Detalle de pago",
              onPressedBack: Get.back,
            ),
            Expanded(
              child: BodyWidget(
                children: [
                  ContainerSectionWidget(children: [
                    Text(
                      "Cliente:",
                      style: stileTextBasic,
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      controller.collectingController.data!.cliente,
                      style: stileTextBasic.copyWith(
                          fontWeight: FontWeight.w800, fontSize: 17),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(controller.collectingController.data!.cursoParalelo),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      const SizedBox(
                        height: 10,
                      ),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      Text(
                        "Datos de facturación:",
                        style: stileTextBasic,
                      ),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      const SizedBox(
                        height: 4,
                      ),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      Text(
                        "${controller.collectingController.data!.datosFacturacion!.nombres} ${controller.collectingController.data!.datosFacturacion!.apellidoPaterno} ${controller.collectingController.data!.datosFacturacion!.apellidoMaterno}",
                        style: stileTextBasic.copyWith(
                            fontWeight: FontWeight.w800, fontSize: 16),
                      ),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      const SizedBox(
                        height: 4,
                      ),
                    if (controller
                            .collectingController.data!.datosFacturacion !=
                        null)
                      Text(
                          controller.collectingController.data!
                              .datosFacturacion!.correo,
                          style: stileTextBasic),
                    const SizedBox(height: 15),
                    main(stileTextBasic),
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
                                  fontWeight: FontWeight.w800,
                                  fontSize: Get.height < 750 ? 14 : 17)),
                          const Spacer(),
                          Text("\$${controller.total.toStringAsFixed(2)}",
                              style: stileTextBasic.copyWith(
                                  fontWeight: FontWeight.w800, fontSize: 18)),
                        ],
                      ),
                    )
                  ]),
                ],
              ),
            ),
            myFloatinButton(),
          ],
        ),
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
          Get.toNamed(Routes.payRegister);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Continuar",
              style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontSize: Get.height < 700
                      ? 14
                      : Get.height < 750
                          ? 16
                          : 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 5),
            Icon(
              Icons.arrow_forward_rounded,
              color: Get.theme.colorScheme.surface,
            )
          ],
        ),
      ),
    );
  }

  Container main(stileTextBasic) {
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
          Text("Productos",
              style: TextStyle(fontSize: Get.height < 750 ? 12 : 14)),
          const SizedBox(height: 8),
          // linea entrecortada de izq a derecha
          const SizedBox(
            height: 0.5,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...products(stileTextBasic),
          const SizedBox(height: 8),

          Text(
            "Detalle de pago",
            style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const SizedBox(
            height: 0.5,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),
          otherItems("Subtotal", "\$${controller.subTotal.toStringAsFixed(2)}",
              stileTextBasic),
          const SizedBox(height: 8),
          otherItems("Iva", "\$${0.0.toStringAsFixed(2)}", stileTextBasic),

          const SizedBox(height: 8),
          otherItems("Descuento",
              "\$${controller.disscount.toStringAsFixed(2)}", stileTextBasic),
        ],
      ),
    );
  }

  Row otherItems(String text, String value, TextStyle stileTextBasic) {
    return Row(
      children: [
        Text(text,
            style: stileTextBasic.copyWith(
              fontSize: Get.height < 750 ? 12 : 14,
            )),
        const Spacer(),
        Text(value,
            style: stileTextBasic.copyWith(fontWeight: FontWeight.w800)),
      ],
    );
  }

  List<Padding> products(TextStyle stileTextBasic) {
    return controller.collectingController.pays.keys.map((e) {
      Producto p = controller.collectingController.data!.productos
          .firstWhere((element) => element.idproducto == e);
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    p.producto,
                    style: stileTextBasic.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Text(
                  "\$${controller.collectingController.pays[e]!.toStringAsFixed(2)}",
                  style: stileTextBasic.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 1),
            if (p.descuentoMostrarEtiqueta)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Get.theme.colorScheme.onInverseSurface,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.grey.withOpacity(0.5),
                  //     spreadRadius: 1,
                  //     blurRadius: 7,
                  //     offset: const Offset(0, 3), // changes position of shadow
                  //   ),
                  // ],
                ),
                // padding:
                // const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                child: Text("${p.porcentajeDescuento} %",
                    style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xff009EF7),
                        fontWeight: FontWeight.w600)),
              ),
            const SizedBox(height: 1),
            Text(
                "${DateFormat('dd MMM').format(p.fechaInicio)} al ${DateFormat('dd MMM').format(p.fechaFin)}",
                style: stileTextBasic.copyWith(
                    fontSize: Get.height < 750 ? 11 : 13,
                    color: Get.theme.colorScheme.onSecondary)),
          ],
        ),
      );
    }).toList();
  }
}
