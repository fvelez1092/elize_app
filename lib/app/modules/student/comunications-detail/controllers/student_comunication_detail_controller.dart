import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/student/comunication/student_comunications_response_model.dart';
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
  List<MyFiles> files = [];
  late StudentComunicationProvider scp;
  final isLoading = true.obs;

  @override
  void onInit() async {
    scp = Get.find();
    comunication = Get.arguments;

    await getDetail();
    super.onInit();
  }

  Future<void> getDetail() async {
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
        token: dashboardController.modules.token,
        idcomunicacion: comunication.id!,
      );

      if (detail.ok) {

        // Extraer una sola vez el detalle{}
         final datos = detail.datos;
        final detalleComunicacion = datos!.first;

        // Actualizar `comunication`
        comunication
          ..emisor = detalleComunicacion.emisor
          ..detalle = detalleComunicacion.detalle
          ..idEmisor = detalleComunicacion.idEmisor;

        // Archivos
        // Si `files` es RxList, usa .value; si no, ver nota.
        files = detalleComunicacion.archivos ?? const [];

        // Evitar `firstWhereOrNull` + `remove` (dos pasadas); usa removeWhere (una pasada)
        final studentHome = Get.find<StudentHomeController>();
        final studentComms = Get.find<StudentComunicationsController>();

        studentHome.dontReadComunications
            .removeWhere((e) => e.id == comunication.id);

        studentComms.comunicationsDontRead
            .removeWhere((e) => e.id == comunication.id);

      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
        logger.e(s);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
