import 'package:elize/app/data/models/made_payments_response_model.dart';
import 'package:elize/app/modules/collecting/widgets/state_pay_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CardMadePayWidget extends StatelessWidget {
  const CardMadePayWidget({super.key, required this.madePayment});
  final MadePayment madePayment;

  @override
  Widget build(BuildContext context) {
    double total = 0;
    int complete = 0;
    int abonado = 0;

    madePayment.movimientoDetalle.forEach((element) {
      total += element.pagoReal ?? 0;
      if (element.idestadoMovimiento == 2) {
        complete++;
      } else if (element.idestadoMovimiento == 3) {
        abonado++;
      }
    });
    String productos =
        "${complete > 0 ? "$complete${complete > 1 ? "s" : ""} completado${abonado > 0 ? " y" : ""}" : ""} ${abonado > 0 ? "$abonado abonado${abonado > 1 ? "s" : ""}" : ""}";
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
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: ColorsApp.negroTitles),
          ),
          if (complete > 0 || abonado > 0)
            Text(productos,
                style: const TextStyle(
                    fontSize: 14,
                    color: ColorsApp.titleDrawer,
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
        Text(DateFormat('dd/MM/yyyy hh:mm').format(madePayment.fechaMovimiento),
            style: const TextStyle(
                fontSize: 14,
                color: ColorsApp.lineDrawer,
                fontWeight: FontWeight.w400)),
        Text("\$${total.toStringAsFixed(2)}",
            style: const TextStyle(
                fontSize: 16,
                color: ColorsApp.negroTitles,
                fontWeight: FontWeight.w900)),
      ],
    );
  }
}
