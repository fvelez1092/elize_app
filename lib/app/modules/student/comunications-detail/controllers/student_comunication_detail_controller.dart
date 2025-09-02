import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:elize/app/data/providers/student/comunications/student_comunication_provider.dart';
import 'package:elize/app/modules/student/comunications/controllers/student_comunications_controller.dart';
import 'package:elize/app/modules/student/home-student/controllers/student_home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('StudentComunicationDetailController');

class StudentComunicationDetailController extends GetxController {
  late StudentComunication comunication;
  List files = [];
  late StudentComunicationProvider scp;
  final isLoading = true.obs;

  @override
  void onInit() async {
    scp = Get.find();
    comunication = Get.arguments;

    await getDetail();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> getDetail() async {
    // await GlobalMemory.to.removeNotification();
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar(
          '¡No tienes conexión a internet!',
          type: TypeSnackBar.warning,
        );
        return;
      }
      isLoading.value = true;

      var detail = await scp.getDetalle(
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        // idemisor: comunication.idEmisor!,
        token: dashboardController.modules.token,
        idcomunicacion: comunication.id!,
      );

      if (detail.ok) {
        comunication.emisor = detail.datos![0].emisor;
        comunication.detalle = detail.datos![0].detalle;
        files = detail.datos![0].archivos;
        comunication.idEmisor = detail.datos![0].idEmisor;

        var comunicationToRemove = Get.find<StudentHomeController>()
            .dontReadComunications
            .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationToRemove != null) {
          Get.find<StudentHomeController>().dontReadComunications.remove(
                comunicationToRemove,
              );
        }

        var comunicationComunicationToRemove =
            Get.find<StudentComunicationsController>()
                .comunicationsDontRead
                .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationComunicationToRemove != null) {
          Get.find<StudentComunicationsController>()
              .comunicationsDontRead
              .remove(comunicationComunicationToRemove);
        }

        // Se añaden los archivos al controlador
        if (comunication.archivos) {
          files = detail.datos![0].archivos;
        }

      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(s);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
