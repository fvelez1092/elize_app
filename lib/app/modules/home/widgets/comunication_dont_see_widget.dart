import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComunicationDontSeeWidget extends StatelessWidget {
  const ComunicationDontSeeWidget(
      {super.key,
      required this.date1,
      required this.date2,
      required this.subject,
      required this.activity,
      required this.type});

  final String date1;

  final String date2;
  // asignatura
  final String subject;

  final String activity;

  final String type;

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
            "$subject  $activity",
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
            type,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          date1,
          style: const TextStyle(
            color: Color(0xff969696),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          date2,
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
