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
import 'package:logger/logger.dart';

var logger = Logger();

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  List<dynamic> files = [];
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

      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   status: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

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

      // logger.w("Detalle de comunicación obtenido: ${detail.datos}");

      // Registrar la respuesta del detalle
      logger.i('''
          ───────────────────────────────────────────────────────────────
          📊 RESPUESTA DETALLE DE COMUNICACIÓN (representante):
            • ok: ${detail.ok}
            • exit: ${detail.exit}
            • observación: ${detail.observacion}
          ───────────────────────────────────────────────────────────────
          ''');

      if (detail.ok) {
        // Crear una nueva instancia actualizada con los datos del detalle
        comunication = comunication.copyWith(
            // No actualizamos estos campos aquí ya que vienen del backend original
            // y podrían sobrescribir datos más recientes
            );

        // Los archivos se manejan por separado
        files = detail.datos![0].archivos;

        // Comentado: Ya no necesitamos actualizar respuestas aquí
        // comunication.respuestas = detail.datos![0].respuestas;
        // comunication.respuesta = detail.datos![0].respuesta;

        // if (comunication.respuestas?.isNotEmpty ?? false) {
        //   controllerExpantioTile.collapse();
        // }

        // for (var r in comunication.respuestas) {
        //   responses.insert(0, r);
        // }
        // responses.refresh();
        // llamar al callback
        // callback();
        // callback();

        //  hacer esto luego de 5 seg

        // Future.delayed(const Duration(seconds: 3), () {
        var comunicationToRemove = Get.find<HomeController>()
            .dontReadComunications
            .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationToRemove != null) {
          Get.find<HomeController>()
              .dontReadComunications
              .remove(comunicationToRemove);
        }

        var comunicationComunicationToUpdate =
            Get.find<ComunicationsController>()
                .allComunications
                .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationComunicationToUpdate != null) {
          // Crear una nueva instancia marcada como vista usando copyWith
          var updatedComunication =
              comunicationComunicationToUpdate.copyWith(visto: true);

          // Encontrar el índice del elemento original
          int index = Get.find<ComunicationsController>()
              .allComunications
              .indexWhere((element) => element.id == comunication.id);

          if (index != -1) {
            // Reemplazar el elemento original con el actualizado
            Get.find<ComunicationsController>().allComunications[index] =
                updatedComunication;
            // Refrescar la lista para actualizar la UI
            Get.find<ComunicationsController>().allComunications.refresh();

            // Actualizar también nuestra instancia local
            comunication = updatedComunication;
          }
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
      // await EasyLoading.dismiss();
    }
  }

  /// ✅ FUNCIÓN CENTRALIZADA: Maneja toda la lógica del botón flotante
  bool shouldShowFloatingButton() {
    // ✅ NUEVA CONDICIÓN: Los estudiantes no pueden ver el botón flotante de chat
    if (GlobalMemory.to.isStudent) {
      logger.i('''
🔍 FLOATING BUTTON DEBUG (REPRESENTANTE) - ESTUDIANTE DETECTADO:
   🚫 El usuario actual es estudiante - botón flotante oculto
   💡 Solo representantes y docentes pueden acceder a chats
      ''');
      return false;
    }

    // Lógica simplificada: para representantes, usar directamente puedeResponder
    bool canRespond = comunication.puedeResponder;
    bool hasExpiry = comunication.fechaCaducidad != null;
    bool isExpired = hasExpiry ? comunication.estaVencida : false;

    // Lógica final: mostrar si puede responder Y (no tiene fecha de caducidad O no está vencida)
    bool shouldShow = canRespond && (!hasExpiry || !isExpired);

    logger.i('''
🔍 FLOATING BUTTON DEBUG (REPRESENTANTE) - CENTRALIZADO:
   📊 DATOS DEL BACKEND:
      • puedeResponder: $canRespond
      • fechaCaducidad: ${comunication.fechaCaducidad}
      • estaVencida: $isExpired
   
   🧮 LÓGICA CALCULADA:
      • hasExpiry: $hasExpiry
      • canRespond: $canRespond
      • shouldShow: $shouldShow
   
   💡 DIAGNÓSTICO:
      ${canRespond ? '✅ Backend permite responder' : '❌ Backend NO permite responder'}
      ${hasExpiry ? '⏰ Tiene fecha de caducidad' : '♾️ Sin fecha de caducidad (siempre activa)'}
      ${isExpired ? '🔒 EXPIRADA - no se puede responder' : '🔓 Activa - se puede responder'}
      ${shouldShow ? '🟢 BOTÓN SE MOSTRARÁ' : '🔴 BOTÓN NO SE MOSTRARÁ'}
    ''');

    return shouldShow;
  }
}
