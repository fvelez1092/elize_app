import 'package:cached_network_image/cached_network_image.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectCardWidget extends StatelessWidget {
  const SubjectCardWidget({
    super.key,
    required this.subject,
    required this.teacher,
    required this.description,
    required this.countActivities,
    required this.conutActivitiesActive,
    required this.countActivitiesPending,
    this.file,
  });

  final String subject;
  final String teacher;
  final String? description;
  final String countActivities;
  final int conutActivitiesActive;
  final int countActivitiesPending;
  final MyFiles? file;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      padding: const EdgeInsets.all(borderRadius + 3),
      margin: EdgeInsets.only(bottom: GlobalMemory.to.padding.right),
      width: double.infinity,

      // height: 100,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        // degradado
        gradient: file != null
            ? LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.center,
                colors: [
                  Get.theme.colorScheme.onPrimary,
                  Get.theme.colorScheme.surface. withValues(alpha: 0.4),
                ],
              )
            : null,
        // color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        image: file != null
            ? DecorationImage(
                // colorFilter: ColorFilter.mode(Colors.black. withValues(alpha: 0.5), BlendMode.darken),
                // transparencia
                colorFilter: ColorFilter.mode(
                    Colors.black. withValues(alpha: 0.9), BlendMode.dstATop),
                image: CachedNetworkImageProvider("${ApiConfig.filesUrl}/${file?.path}"),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject,
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 13
                      : Get.height < 750
                          ? 15
                          : 17,
                  fontWeight: FontWeight.w800,
                  color: file != null
                      ? Get.theme.colorScheme.surface
                      : Get.theme.colorScheme.primaryContainer)),
          SizedBox(
            height: Get.height < 700
                ? 3
                : Get.height < 750
                    ? 5
                    : 7,
          ),
          Text(teacher,
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 8
                      : Get.height < 750
                          ? 10
                          : 12,
                  fontWeight: FontWeight.w500,
                  color: file != null
                      ? Get.theme.colorScheme.surface
                      : Get.theme.colorScheme.onPrimary)),
          if (description != null && description!.isNotEmpty) ...[
            SizedBox(
              height: Get.height < 700
                  ? 3
                  : Get.height < 750
                      ? 5
                      : 7,
            ),
            Text(
              description!,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 8
                      : Get.height < 750
                          ? 10
                          : 12,
                  fontWeight: FontWeight.normal,
                  color: file != null
                      ? Get.theme.colorScheme.surface. withValues(alpha: 0.7)
                      : Get.theme.colorScheme.onSecondary),
            ),
          ],
          SizedBox(
            height: Get.height < 700
                ? 10
                : Get.height < 750
                    ? 12
                    : 15,
          ),
          // if (int.parse(countActivities)>0 )
          rowActivities(),
        ],
      ),
    );
  }

  Widget rowActivities() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          countActivities +
              (int.parse(countActivities) == 1 ? " actividad" : " actividades"),
          style: TextStyle(
              fontSize: Get.height < 700
                  ? 8
                  : Get.height < 750
                      ? 10
                      : 12,
              fontWeight: FontWeight.normal,
              color: file != null
                  ? Get.theme.colorScheme.surface
                  : Get.theme.colorScheme.onSecondary),
        ),
        const SizedBox(
          width: 7,
        ),
        Expanded(
          child: Wrap(
            spacing: 7,
            // spacing en vertical
            runSpacing: 7,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.end,

            children: [
              if (conutActivitiesActive != 0)
                ShadeContainerWidget(
                    text:
                        "$conutActivitiesActive ${conutActivitiesActive == 1 ? "activa" : "activas"}",
                    style: TextStyle(
                        fontSize: Get.height < 700
                            ? 8
                            : Get.height < 750
                                ? 10
                                : 12,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.success),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5)),

              // ),
              if (countActivitiesPending != 0)
                ShadeContainerWidget(
                    text:
                        "$countActivitiesPending ${countActivitiesPending == 1 ? "corrección" : "correcciones"}",
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 10 : 12,
                        fontWeight: FontWeight.w700,
                        color: Get.theme.colorScheme.primary. withValues(alpha: 0.8)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5)),
            ],
          ),
        )
      ],
    );
  }
}
