import 'package:elize/app/data/models/made_payments_response_model.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

class CardMadePayWidget extends StatelessWidget {
  const CardMadePayWidget({super.key, required this.madePayment});
  final MadePayment madePayment;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "matricula",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: ColorsApp.negroTitles),
          ),
          const Text("1 producto completado y 2 abonados",
              style: TextStyle(
                  fontSize: 14,
                  color: ColorsApp.titleDrawer,
                  fontWeight: FontWeight.w400)),
          const SizedBox(
            height: 10,
          ),
          botPrice()
        ],
      ),
    );
  }

  Widget botPrice() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text("17 de may 2023 15:00",
            style: TextStyle(
                fontSize: 14,
                color: ColorsApp.lineDrawer,
                fontWeight: FontWeight.w400)),
        Text("\$100,00",
            style: TextStyle(
                fontSize: 16,
                color: ColorsApp.negroTitles,
                fontWeight: FontWeight.w900)),
      ],
    );
  }
}
