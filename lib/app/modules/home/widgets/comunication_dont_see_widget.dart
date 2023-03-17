import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComunicationDontSeeWidget extends StatelessWidget {
  const ComunicationDontSeeWidget({
    super.key,
    required this.comunication,
  });

  final Comunication comunication;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Get.theme.colorScheme.onBackground,
        // color: Get.theme.colorScheme.onBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDate(),
          Text(
            comunication.tipoComunicacion,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Get.theme.colorScheme.onPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
            // textAlign: TextAlign.start,
          ),
          Text(
            comunication.asunto,
            style: TextStyle(
                color: Get.theme.colorScheme.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Row _buildDate() {
    DateTime date = comunication.fechaComunicacion;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          // datatime to string,
          "${mapDays[date.weekday]!.toUpperCase()} ${date.day}",
          style: const TextStyle(
            color: Color(0xff969696),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          // month to string
          "${mapMonths[date.month]!.toUpperCase()} ${date.year}",
          style: const TextStyle(
            color: Color(0xff969696),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
