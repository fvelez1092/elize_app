import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/justification-register/widgets/parcial_selector_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/justification_controller.dart';
import '../widgets/card_justification_widget.dart';

class JustificationView extends GetView<JustificationController> {
  const JustificationView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              MyAppBarWidget(
                text: "Mis justificaciones",
                onPressedBack: Get.back,
              ),
              Expanded(
                child: Padding(
                  padding: GlobalMemory.to.padding,
                  child: RefreshIndicator(
                    onRefresh: controller.fetchJustifications,
                    child: Obx(
                      () => myList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: Obx(() => InkWell(
          onTap: controller.isLoading.value || controller.isLoadingPartials.value
            ? null
            : () {
                Get.toNamed(Routes.justificationRegister, arguments: {
                  'clasesInfo': controller.clasesInfo.toList(),
                  'parciales': controller.partials.toList(),
                  'selectedPartial': controller.selectedPartialForWidget,
                });
              },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              color: controller.isLoading.value 
                ? Colors.grey[400]  // Color gris cuando está deshabilitado
                : Get.theme.colorScheme.primary,
            ),
            height: Get.height < 750 ? 45 : 50,
            width: Get.height < 750 ? 50 : 55,
            margin: const EdgeInsets.only(bottom: 15, right: 10),
            child: Icon(
              Icons.edit_outlined,
              color: controller.isLoading.value 
                ? Colors.grey[600]  // Ícono gris cuando está deshabilitado
                : Get.theme.colorScheme.surface,
              size: Get.height < 750 ? 25 : 28,
            ),
          ),
        )));
  }

  Column myList() {
    return Column(
      children: [
        // Selector de parciales
        Container(
          margin: const EdgeInsets.only(bottom: 15),
          child: Obx(() => ParcialSelectorWidget(
                parciales: controller.partials,
                selectedParcial: controller.selectedPartialForWidget,
                onChanged: controller.onPartialChangedFromWidget,
                isLoading: controller.isLoadingPartials.value,
                enabled: !controller.isLoading.value,
              )),
        ),
        Expanded(
          child:
              controller.justifications.isEmpty && !controller.isLoading.value
                  ? const SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: DontDataWidget(
                        svgDir: 'assets/svgs/icon-dont-justification.svg',
                        textTitle: "Sin justificaciones",
                        textSubtitle:
                            "¡Al parecer aún no has enviado justificaciones!",
                      ),
                    )
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: controller.isLoading.value
                          ? 5
                          : controller.justifications.length,
                      itemBuilder: (context, index) {
                        final justification = controller.isLoading.value 
                            ? null 
                            : controller.justifications[index];
                            
                        return GestureDetector(
                          child: CardJustificationWidget(
                            justificacion: justification,
                            loading: controller.isLoading.value,
                            isExpanded: false,
                            index: index, // Agregar índice para numeración
                          ),
                          onTap: () {
                            if (controller.isLoading.value || justification == null) return;
                            // Mostrar modal con detalles
                            controller.showJustificationDetails(justification);
                          },
                        );
                      },
                    ),
        ) // Es
      ],
    );
  }
}
