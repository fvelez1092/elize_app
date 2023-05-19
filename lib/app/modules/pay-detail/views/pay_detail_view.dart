import 'package:elize/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/pay_detail_controller.dart';

class PayDetailView extends GetView<PayDetailController> {
  PayDetailView({Key? key}) : super(key: key);

  final stileTextBasic = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: Get.theme.colorScheme.onPrimary);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBarWidget(
              text: "Detalle del pago",
              onPressedBack: () => Get.back(),
            ),
            const SizedBox(height: 15),
            BodyWidget(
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
                    "Nombre covena",
                    style: stileTextBasic.copyWith(
                        fontWeight: FontWeight.w800, fontSize: 17),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  const Text("My periodo"),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Datos de facturacion:",
                    style: stileTextBasic,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    "Nobres De Los Datos De La Factura",
                    style: stileTextBasic.copyWith(
                        fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text("correo", style: stileTextBasic),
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
                        Text("1000",
                            style: stileTextBasic.copyWith(
                                fontWeight: FontWeight.w800, fontSize: 18)),
                      ],
                    ),
                  )
                ])
              ],
            )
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
          const Text("Productos"),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Matricula",
                style: stileTextBasic.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                "1000",
                style: stileTextBasic.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            "2 de Abr al 31 de Abr",
            style: stileTextBasic,
          ),
          const SizedBox(height: 8),
          Text(
            "Detalle de pago",
            style: stileTextBasic.copyWith(fontWeight: FontWeight.w600),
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
          Row(
            children: [
              Text("Subtotal", style: stileTextBasic),
              const Spacer(),
              Text("1000",
                  style: stileTextBasic.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text("IVA", style: stileTextBasic),
              const Spacer(),
              Text("1000",
                  style: stileTextBasic.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),

          const SizedBox(height: 8),
          Row(
            children: [
              Text("Descuento", style: stileTextBasic),
              const Spacer(),
              Text("1000",
                  style: stileTextBasic.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }
}
