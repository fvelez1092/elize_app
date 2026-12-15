import 'package:elize/app/data/models/representative/made_payments_response_model.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatePayWidget extends StatelessWidget {
  const StatePayWidget({super.key, required this.madePayment});
  final MadePayment madePayment;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.inverseSurface,
            borderRadius: BorderRadius.circular(50),
            // border: Border.all(
            //   color: madePayment.idestadoMovimiento == 2
            //       ? ColorsApp.success
            //       : Get.theme.colorScheme.onSurface,
            //   width: 2,
            // ),
          ),
          child: Text(
            madePayment.estadoMovimiento,
            style: TextStyle(
              color: madePayment.idestadoMovimiento == 2 ? ColorsApp.success : Get.theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
        // Row(
        //   children: [
        //     Container(
        //       padding: const EdgeInsets.all(8),
        //       decoration: BoxDecoration(
        //         color: const Color(0xffF0F3FC),
        //         borderRadius: BorderRadius.circular(50),
        //       ),
        //       child: const Icon(
        //         Icons.file_download_outlined,
        //         size: 25,
        //       ),
        //     ),
        //     const SizedBox(width: 15),
        //     Container(
        //       padding: const EdgeInsets.all(8),
        //       decoration: BoxDecoration(
        //         color: const Color(0xffF0F3FC),
        //         borderRadius: BorderRadius.circular(50),
        //       ),
        //       child: const Icon(
        //         Icons.share_outlined,
        //         size: 25,
        //       ),
        //     ),
        //   ],
        // )
      ],
    );
  }
}
