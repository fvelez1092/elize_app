import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectCardWidget extends StatelessWidget {
  const SubjectCardWidget(
      {super.key,
      required this.subject,
      required this.teacher,
      required this.countActivities,
      required this.conutActivitiesActive,
      required this.countActivitiesPending});

  final String subject;
  final String teacher;
  final String countActivities;
  final int conutActivitiesActive;
  final int countActivitiesPending;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      // height: 100,
      decoration: BoxDecoration(
          color: Get.theme.colorScheme.onBackground,
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Get.theme.colorScheme.onPrimary)),
          const SizedBox(
            height: 4,
          ),
          Text(teacher,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff969696))),
          const SizedBox(
            height: 4,
          ),
          Text(countActivities + (int.parse(countActivities) == 1
                    ? " Actividad"
                    : " Actividades"),
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff494949))),
          const SizedBox(
            height: 4,
          ),
          if (conutActivitiesActive != 0 || countActivitiesPending != 0)
            rowActivities(),
        ],
      ),
    );
  }

  Widget rowActivities() {
    return Row(
      children: [
        if (conutActivitiesActive != 0)
          Container(
            decoration: BoxDecoration(
                color: const Color(0xff1DD973),
                borderRadius: BorderRadius.circular(3)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 3),
              child: Text(
                "$conutActivitiesActive ${conutActivitiesActive==1? "activa": "activas"}",
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Get.theme.colorScheme.surface),
              ),
            ),
          ),
        const SizedBox(
          width: 7,
        ),
        if (countActivitiesPending != 0)
          Container(
            decoration: BoxDecoration(
                color: const Color(0xffF3C00A),
                borderRadius: BorderRadius.circular(3)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 3),
              child: Text(
                "$countActivitiesPending corrección",
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Get.theme.colorScheme.surface),
              ),
            ),
          ),
      ],
    );
  }
}
