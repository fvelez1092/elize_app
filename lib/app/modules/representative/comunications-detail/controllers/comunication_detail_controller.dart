import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('ComunicationDetailController');

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  final files = <dynamic>[].obs;
  late ComunicationProvider rComunicationProvider;
  final isLoading = true.obs;

  // final responses = <Respuesta>[].obs;

  // FocusNode fn = FocusNode();
  // final messagesWidget = <ChatMessage>[].obs;
  // TickerProvider tp;

  // ComunicationDetailController({required this.tp});

  // ExpansionTileController controllerExpantioTile = ExpansionTileController();

  @override
  void onInit() async {
    rComunicationProvider = Get.find();
    comunication = Get.arguments;
    await getDetail();
    super.onInit();
  }

  @override
  void onReady() {
    // var gotoChat = Get.arguments["goToChat"];
    // if (gotoChat ?? false) {
    //   Get.toNamed(
    //     Routes.COMUNICATION_CHAT,
    //   );
    // }
    super.onReady();
  }

  Future<void> getDetail() async {
    // await GlobalMemory.to.removeNotification();
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      isLoading.value = true;

      final idPeriodo = dashboardController.representativeSelected!.idperiodo;
      final idPersonaEstudiante =
          dashboardController.representativeSelected!.idpersonaEstudiante;
      final idPersonaRepresentante = GlobalMemory.to.institution.idpersona;
      final idComunicacion = comunication.id.toString();
      final idPersonaValidacion = comunication.idPersonaValidacion;

      logger.i('''
      ───────────────────────────────────────────────────────────────
      🔍 OBTENER DETALLE COMUNICACIÓN - PARÁMETROS (representante):
        • idPeriodo: $idPeriodo
        • idPersonaEstudiante: $idPersonaEstudiante
        • idPersonaRepresentante: $idPersonaRepresentante
        • idComunicacion: $idComunicacion
        • idPersonaValidacion: $idPersonaValidacion
      ───────────────────────────────────────────────────────────────
      ''');

      var detail = await rComunicationProvider.getDetalle(
          idPeriodo: idPeriodo,
          idPersonaEstudiante: idPersonaEstudiante,
          idPersonaRepresentante: idPersonaRepresentante,
          // idemisor: comunication.idEmisor!,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!,
          idPersonaValidacion: comunication.idPersonaValidacion);

      if (detail.ok) {

        // Se actualizan las listas de comunicaciones sin leer del home
        var comunicationToRemove = Get.find<HomeController>()
            .dontReadComunications
            .firstWhereOrNull((element) => element.id == comunication.id);

        // Se elimina la comunicación de la lísta de no leídos
        if (comunicationToRemove != null) {
          Get.find<HomeController>()
              .dontReadComunications
              .remove(comunicationToRemove);
        }

        final controller = Get.find<ComunicationsController>();

        // Busca la comunicación existente para actualizarla como vista
        var comunicationToUpdate =
            controller.allComunications.
            firstWhereOrNull((element) => element.id == comunication.id);

        if (comunicationToUpdate != null) {
          // Marca como vista la comunicación
          var updatedComunication =
              comunicationToUpdate.copyWith(visto: true);

          // Encontrar el índice del elemento original
          int index = controller
              .allComunications
              .indexWhere((element) => element.id == comunication.id);

          if (index != -1) {
            // Reemplazar el elemento original con el actualizado
            controller.allComunications[index] =
                updatedComunication;
            // Refrescar la lista para actualizar la UI
            controller.allComunications.refresh();

            // Actualizar también nuestra instancia local
            comunication = updatedComunication;
          }
        }

        // Se añaden los archivos al controlador
        if (comunication.archivos) {
          files.value = detail.datos![0].archivos;
        } else {
          files.value = [];
        }

        // Get.find<ComunicationsController>().comunicationsDontRead.refresh();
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
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  /// FUNCIÓN CENTRALIZADA: Maneja toda la lógica del botón flotante
  bool shouldShowFloatingButton() {
    // NUEVA CONDICIÓN: Los estudiantes no pueden ver el botón flotante de chat
    if (GlobalMemory.to.isStudent) {
      logger.i('''
🔍 FLOATING BUTTON DEBUG (REPRESENTANTE) - ESTUDIANTE DETECTADO:
   🚫 El usuario actual es estudiante - botón flotante oculto
   💡 Solo representantes y docentes pueden acceder a chats
      ''');
      return false;
    }

    // Lógica simplificada: solo verificar puedeResponder
    bool canRespond = comunication.puedeResponder;

    return canRespond;
  }

  /// Actualiza el contenido del detalle de la comunicación a partir
  /// de una nueva, sin reemplazar la vista.
  ///
  ///  [newComunication] Comunicación nueva para actualizar la vista
  Future<void> updateComunication(Comunication newComunication) async {
    try {
      // establece el status de cargando
      isLoading.value = true;
      // reemplaza la comunicación actual por la nueva
      comunication = newComunication;
      // realiza nuevamente la petición
      await getDetail();
      // actualiza la vista
      update();
    } catch (e, s) {
      logger.e('Error actualizando comunicación: $e');
      logger.e('StackTrace: $s');
    } finally {
      // se retira el status de cargando
      isLoading.value = false;
    }
  }
}
