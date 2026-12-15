import 'package:elize/app/data/models/representative/made_payments_response_model.dart';
import 'package:elize/app/modules/representative/collecting/widgets/state_pay_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CardMadePayWidget extends StatelessWidget {
  const CardMadePayWidget({super.key, required this.madePayment});
  final MadePayment madePayment;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    double total = 0;
    int complete = 0;
    int abonado = 0;

    for (var element in madePayment.movimientoDetalle) {
      total += element.pagoReal ?? 0;
      if (element.idestadoMovimiento == 2) {
        complete++;
      } else if (element.idestadoMovimiento == 3) {
        abonado++;
      }
    }
    String productos =
        "${complete > 0 ? "$complete completado${abonado > 0 ? " y" : ""}" : ""} ${abonado > 0 ? "$abonado abonado${abonado > 1 ? "s" : ""}" : ""}";
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Movimiento #${madePayment.numero}",
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 15
                    : Get.height < 750
                        ? 17
                        : 20,
                fontWeight: FontWeight.w800,
                color: Get.theme.colorScheme.primaryContainer),
          ),
          Text(
            madePayment.movimientoDetalle.length > 1
                ? "Mas de un producto"
                : madePayment.movimientoDetalle[0].producto,
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 12
                    : Get.height < 750
                        ? 14
                        : 17,
                fontWeight: FontWeight.w800,
                color: Get.theme.colorScheme.primaryContainer. withValues(alpha: 0.5)),
          ),
          if (complete > 0 || abonado > 0)
            Text(productos,
                style: TextStyle(
                    fontSize: 14,
                    color: Get.theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w400)),
          const SizedBox(
            height: 5,
          ),
          StatePayWidget(madePayment: madePayment),
          const SizedBox(
            height: 5,
          ),
          botPrice(total)
        ],
      ),
    );
  }

  Widget botPrice(double total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
              // DateFormat('dd/MM/yyyy hh:mm').format(madePayment.fechaMovimiento),
              '${madePayment.fechaMovimiento.day} de ${mapMonths[madePayment.fechaMovimiento.month]} a las ${DateFormat("HH:mm:ss").format(madePayment.fechaMovimiento)} ',
              style: TextStyle(
                  fontSize: Get.height < 750 ? 12 : 14,
                  color: ColorsApp.lineDrawer,
                  fontWeight: FontWeight.w400)),
        ),
        Text("\$${total.toStringAsFixed(2)}",
            style: TextStyle(
                fontSize: Get.height < 750 ? 14 : 16,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.w900)),
      ],
    );
  }
}
