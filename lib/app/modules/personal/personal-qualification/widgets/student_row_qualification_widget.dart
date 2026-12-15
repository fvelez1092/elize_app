import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/personal/personal-qualification/controllers/personal_qualification_controller.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/widgets/alerts_personal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class StudentRowQualificationWidget extends StatelessWidget {
  const StudentRowQualificationWidget({
    super.key,
    this.student,
    required this.decimals,
    required this.isloading,
    required this.texteditindController,
    this.delivered,
    required this.maxNote,
    required this.minNote,
    required this.value,
    required this.showChecbox,
  });

  final RxBool? value;
  final Estudiante? student;
  final RxBool isloading;
  final TextEditingController? texteditindController;
  // entregado si o no
  final RxBool? delivered;
  final double maxNote;
  final double minNote;
  final int decimals;
  final RxBool showChecbox;
  // final text = "".obs;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.only(bottom: 10, right: 15),
      child: InkWell(
        onTap: () {
          // if (student?.archivoIcono ?? false) {
          modalFilesOrComent(
            context,
            student: student!,
            activa: Get.find<PersonalQualificationController>().activa,
          );
          // }
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() => isloading.value
                ? const SizedBox(
                    width: 10,
                    height: 20,
                  )
                : showChecbox.value
                    ? Checkbox(
                        value: value?.value,
                        onChanged: (valuec) {
                          value?.value = valuec!;
                        })
                    : const SizedBox(
                        width: 10,
                        height: 20,
                      )),
            // const SizedBox(width: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Container(
                  decoration: const BoxDecoration(
                      // borderRadius: BorderRadius.circular(10),
                      // color: Get.theme.colorScheme.onSurface,
                      ),
                  width: Get.height < 750 ? 36 : 40,
                  height: Get.height < 750 ? 36 : 40,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: isloading.value || student?.image == null
                        ? Image.asset(
                            "assets/images/boy_1.png",
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            "${ApiConfig.filesUrl}/${student!.image!.path}",
                            fit: BoxFit.cover,
                          ),
                  )
                  // imagen from url

                  // image from assets
                  ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Obx(() => TextSkeletonAnimatedWidet(
                          isLoading: isloading.value,
                          value: student?.estudiante))),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      if (student?.archivoIcono ?? false)
                        Icon(
                          Icons.attach_file,
                          color: Get.theme.colorScheme.onPrimary,
                          size: Get.height < 750 ? 10 : 12,
                        ),
                      if (student?.comentarioIcono ?? false)
                        Icon(
                          Icons.comment_outlined,
                          color: Get.theme.colorScheme.onPrimary,
                          size: Get.height < 750 ? 10 : 12,
                        ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(width: 10),
            Obx(
              () => isloading.value
                  ? const SizedBox.shrink()
                  : texteditindController != null
                      ? Container(
                          height: 28,
                          width: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            // border: Border.all(
                            //   color: ColorsApp.black,
                            //   width: 1,
                            // ),
                            color: Get.theme.colorScheme.onInverseSurface,
                          ),
                          child:

                              // input de texto
                              TextFormField(
                            textAlign: TextAlign.center,
                            controller: texteditindController,
                            keyboardType:
                                TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              // NUMEROS DECIMALES CON $decimals DIGITOS
                              // FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}')),
                              // ignore: prefer_interpolation_to_compose_strings

                              FilteringTextInputFormatter.allow(
                                // ignore: prefer_interpolation_to_compose_strings
                                RegExp(r'^(\d+)?[.,]?\d{0,' +
                                    decimals.toString() +
                                    '}'),
                              ),
                            ],
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: Get.height < 700
                                      ? 13
                                      : 12), // Ajusta este valor para centrar el cursor
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: Get.theme.colorScheme.onSurface,
                              ),
                            ),
                            style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 12
                                  : Get.height < 750
                                      ? 13
                                      : 14,
                              color: Get.theme.colorScheme.onSurface,
                            ),
                            // strutStyle: const StrutStyle(
                            //   fontSize: 14,
                            //   height: 1,
                            // ),
                            onChanged:
                                // que no permita numeros mayores a 10
                                (value) {
                              // si la cadena esta vacia
                              // text.value = value;
                              if (value.isEmpty) return;
                              // si es coma cambiarla por punto
                              if (value.contains(",")) {
                                value = value.replaceAll(",", ".");
                                texteditindController!.text = value;
                                // cursor al final
                                texteditindController!.selection =
                                    TextSelection.fromPosition(TextPosition(
                                        offset: texteditindController!
                                            .text.length));
                              }
                              if (double.parse(value) > maxNote) {
                                texteditindController!.text =
                                    maxNote.toString();
                                // cursor al final
                                texteditindController!.selection =
                                    TextSelection.fromPosition(TextPosition(
                                        offset: texteditindController!
                                            .text.length));
                              }
                              // nota minima
                              if (double.parse(value) < minNote) {
                                texteditindController!.text =
                                    minNote.toString();
                                // cursor al final
                                texteditindController!.selection =
                                    TextSelection.fromPosition(TextPosition(
                                        offset: texteditindController!
                                            .text.length));
                              }
                            },
                          ),
                        )
                      : delivered == null
                          ? const SizedBox.shrink()
                          : Obx(
                              () => Checkbox(
                                value: delivered!.value,
                                onChanged: (value) {
                                  delivered!.value = value!;
                                },
                              ),
                            ),
            )
          ],
        ),
      ),
    );
  }
}
