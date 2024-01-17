import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class StudentRowQualificationWidget extends StatelessWidget {
  StudentRowQualificationWidget({
    super.key,
    this.student,
    required this.decimals,
    required this.isloading,
    required this.texteditindController,
    this.delivered,
    required this.maxNote,
  });

  final RxBool value = false.obs;
  final Estudiante? student;
  final RxBool isloading;
  final TextEditingController? texteditindController;
  // entregado si o no
  final RxBool? delivered;
  final double maxNote;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: InkWell(
        onTap: () {
          if (student?.archivoIcono ?? false) {
            modalFilesOrComent(context, student!);
          }
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() => GestureDetector(
                  onTap: () {
                    value.value = !value.value;
                    student?.selected = value.value;
                  },
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: value.value ? Get.theme.colorScheme.onPrimaryContainer : ColorsApp.black,
                        width: 1,
                      ),
                      color: value.value ? Get.theme.colorScheme.onPrimaryContainer : Colors.transparent,
                    ),
                  ),
                )),
            const SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                // color: Get.theme.colorScheme.onSurface,
              ),
              width: Get.height < 750 ? 40 : 45,
              height: Get.height < 750 ? 40 : 45,
              child:
                  // image from assets
                  Image.asset(
                "assets/images/boy_1.png",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: TextSkeletonAnimatedWidet(isLoading: isloading, value: student?.estudiante)),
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
                            color: Get.theme.colorScheme.onBackground,
                          ),
                          child:

                              // input de texto
                              TextFormField(
                            textAlign: TextAlign.center,
                            controller: texteditindController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              // NUMEROS DECIMALES CON $decimals DIGITOS
                              // FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}')),
                              // ignore: prefer_interpolation_to_compose_strings
                              FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,' + decimals.toString() + '}')),
                            ],
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 13), // Ajusta este valor para centrar el cursor
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: ColorsApp.black,
                              ),
                            ),
                            style: const TextStyle(
                              fontSize: 14,
                              color: ColorsApp.black,
                            ),
                            // strutStyle: const StrutStyle(
                            //   fontSize: 14,
                            //   height: 1,
                            // ),
                            onChanged:
                                // que no permita numeros mayores a 10
                                (value) {
                              // si la cadena esta vacia
                              if (value.isEmpty) return;
                              if (double.parse(value) > maxNote) {
                                texteditindController!.text = maxNote.toString();
                                // cursor al final
                                texteditindController!.selection = TextSelection.fromPosition(
                                    TextPosition(offset: texteditindController!.text.length));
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
