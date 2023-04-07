import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardPayWidget extends StatelessWidget {
  const CardPayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.background,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 7,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Matricula",
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: ColorsApp.negroTitles)),
                const Text("01/01/2021",
                    style: TextStyle(
                        fontSize: 13,
                        color: ColorsApp.titleDrawer,
                        fontWeight: FontWeight.w600)),
                Text("\$ 76.00",
                    style: TextStyle(
                        fontSize: 19,
                        color: Get.theme.colorScheme.primary,
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ),
          // check box
          Transform.scale(
            scale: 1.5,
            child: Checkbox(
              value: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              fillColor: MaterialStateProperty.all(Get.theme.colorScheme.primary),
              // hoverColor: Get.theme.colorScheme.primary,
              onChanged: (value) {},
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }
}
