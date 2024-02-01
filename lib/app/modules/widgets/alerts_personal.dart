import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

modalFilesOrComent(
  context,
  Estudiante student,
) {
  TextEditingController observationController = TextEditingController(
    text: student.observacion ?? "",
  );
  // var length = 10;
  Get.dialog(AlertDialog(
      scrollable: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      title: SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: topModal(
            title: "Archivos y comentarios",
            subtitle: "De: ${student.estudiante}",
            // paddingZero: true,
            // divider: true,
          ),
        ),
      ),
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: const Text(
            "Cerrar",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xff494949),
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: const Text(
            "Guardar",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xff494949),
            ),
          ),
        ),
      ],
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(height: Get.height < 750 ? 5 : 7),
          // const Divider(
          //   color: ColorsApp.lineDrawer,
          //   thickness: 2,
          //   height: 2,
          // ),
          // SizedBox(height: Get.height < 750 ? 7 : 10),
          if (student.comentario != null) SizedBox(height: Get.height < 750 ? 5 : 7),
          if (student.comentario != null)
            const Text("Comentario:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          if (student.comentario != null) SizedBox(height: Get.height < 750 ? 2 : 4),
          if (student.comentario != null) Text(student.comentario ?? "", style: const TextStyle(fontSize: 13)),
          if (student.archivos!.isNotEmpty) SizedBox(height: Get.height < 750 ? 5 : 7),
          if (student.archivos!.isNotEmpty)
            const Text("Archivos:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          SizedBox(height: Get.height < 750 ? 2 : 4),
          if (student.archivos!.isNotEmpty)
            SizedBox(
                height: Get.height * 0.19,
                width: double.infinity,
                // padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      ...student.archivos!.map((e) {
                        return FileHtmlWidget(
                            urlFile: e.path,
                            name: e.nombre,
                            margin: const EdgeInsets.symmetric(
                              vertical: 3.0,
                            ));
                      }).toList(),
                    ],
                  ),
                )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Observaciones:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              SizedBox(height: Get.height < 750 ? 2 : 4),
              InputWidget(
                hintText: "escriba una observación para el estudiante",
                maxLines: 2,
                controller: observationController,
                onChangeF: (value) {
                  student.observacion = value;
                },
                next: false,
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      )));
}

void showModalRoles({required List<Rol> roles, required indexPeriod}) {
  Get.dialog(
    AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      title: const Text(
        "Roles",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w900,
          color: Color(0xff494949),
        ),
      ),
      content: SizedBox(
        height: 160,
        width: Get.width * 0.6,
        child: ListView.builder(
          itemCount: roles.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // controller.onTapCard(index);
                dashboardController.onTapCardChangeRepresentativeRole(
                  index: index,
                  indexPeriod: indexPeriod,
                );
              },
              child: CardRepresentateWidget(
                names: GlobalMemory.to.periods[indexPeriod].roles[index].rol,
                isSelected:
                    GlobalMemory.to.periodSelected.idperiodo == GlobalMemory.to.periods[indexPeriod].idperiodo &&
                        GlobalMemory.to.periods[indexPeriod].roles[index].idrol == GlobalMemory.to.rol.idrol,
              ),
            );
          },
        ),
      ),
      // actions: [
      //   TextButton(
      //     onPressed: () {
      //       Get.back();
      //     },
      //     child: const Text(
      //       "Cerrar",
      //       style: TextStyle(
      //         fontSize: 14,
      //         fontWeight: FontWeight.w700,
      //         color: Color(0xff494949),
      //       ),
      //     ),
      //   ),
      // ],
    ),
  );
}
