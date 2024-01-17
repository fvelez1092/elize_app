import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardCurseWidget extends StatelessWidget {
  const CardCurseWidget({super.key, required this.curse, required this.subjects});

  final CursoParalelo curse;
  final List<Clase> subjects;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => modalBottomSubjects(context, subjects),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.grey.withOpacity(.5),
          //     blurRadius: 5,
          //     offset: const Offset(0, 3),
          //   ),
          // ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              curse.cursoParalelo ?? '',
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              '${subjects.length} asignaturas',
              style: TextStyle(
                fontSize: Get.height < 750 ? 10 : 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
