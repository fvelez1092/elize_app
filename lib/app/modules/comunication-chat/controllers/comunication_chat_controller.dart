import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_chat_provider.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

class ComunicationChatController extends GetxController {
  final isLoading = true.obs;

  FocusNode fn = FocusNode();
  final messagesWidget = <ChatMessage>[].obs;
  late TickerProvider tp;
  ComunicationChatProvider ccp;

  late Comunication comunication;
  List<Respuesta> respuestas = [];

  ComunicationChatController({required this.ccp});

  final count = 0.obs;
  @override
  void onInit() {
    comunication = Get.arguments;
    getDetail();
    super.onInit();
  }

  void setearTickerProvider(TickerProvider tp) {
    this.tp = tp;
  }

  void loadHistory() async {
    // si estoy montado
    // if (!mounted) return;

    String? previousName;
    DateTime? previousDateTime;
    final history = <ChatMessage>[];

    for (int i = 0; i < respuestas.length; i++) {
      final m = respuestas[i];
      final isMyMsg = m.respuestaDocente == true ? false : true;
      final currentDateTime = m.fechaCreacion ?? DateTime.now();

      // Determinar si necesitamos mostrar un separador de fecha/hora
      bool shouldShowDateSeparator =
          _shouldShowDateSeparator(currentDateTime, previousDateTime);
      bool shouldShowTimeSeparator =
          _shouldShowTimeSeparator(currentDateTime, previousDateTime, isMyMsg);

      // Agregar separador de fecha si es necesario
      if (shouldShowDateSeparator) {
        history.add(_buildDateSeparator(currentDateTime));
      }
      // Agregar separador de hora si es necesario (solo si no hay separador de fecha)
      else if (shouldShowTimeSeparator) {
        history.add(_buildTimeSeparator(currentDateTime));
      }

      // Determinar el nombre a mostrar (usar siempre el nombre del backend)
      String currentDisplayName = m.nombres ?? "desconocido";

      // Solo mostrar nombre si es diferente al anterior Y no hay separador de tiempo
      // (los separadores "resetean" la necesidad de mostrar nombres)
      String? nameToShow = previousName;
      if (shouldShowDateSeparator || shouldShowTimeSeparator) {
        nameToShow = null; // Resetear después de separador
      }

      final chatMessage = ChatMessage(
        isRespondable: !isMyMsg,
        fn: fn,
        r: m,
        isMyMessage: isMyMsg,
        namePrev: nameToShow,
      );

      history.add(chatMessage);
      previousName = currentDisplayName;
      previousDateTime = currentDateTime;
    }

    // Insertar en orden normal (separadores en la posición correcta)
    // Los mensajes más antiguos van al final de la lista visual
    // antes history.reversed y messagesWidgent.insert(0, history.reversed);
    for (var element in history) {
      messagesWidget.add(element);
    }
  }

  /// Determina si se debe mostrar un separador de fecha
  /// Se muestra cuando cambia el día
  bool _shouldShowDateSeparator(DateTime current, DateTime? previous) {
    if (previous == null) return true;

    return current.day != previous.day ||
        current.month != previous.month ||
        current.year != previous.year;
  }

  /// Determina si se debe mostrar un separador de hora
  /// Se muestra cuando han pasado más de 5 minutos entre mensajes del mismo usuario
  /// o cuando cambia el usuario que envía el mensaje
  bool _shouldShowTimeSeparator(
      DateTime current, DateTime? previous, bool isMyMessage) {
    if (previous == null) return false;

    // Si ya hay separador de fecha, no necesitamos separador de hora
    if (_shouldShowDateSeparator(current, previous)) return false;

    // Mostrar separador si han pasado más de 5 minutos
    final difference = current.difference(previous).inMinutes;
    return difference >= 5;
  }

  /// Construye un widget separador de fecha
  ChatMessage _buildDateSeparator(DateTime date) {
    String dateText;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      dateText = "Hoy";
    } else if (messageDate == today.subtract(const Duration(days: 1))) {
      dateText = "Ayer";
    } else {
      dateText = "${date.day}/${date.month}/${date.year}";
    }

    return ChatMessage(
      isRespondable: false,
      fn: fn,
      r: Respuesta(
        id: -1,
        comentario: dateText,
        fechaCreacion: date,
        nombres: "SEPARATOR_DATE",
      ),
      isMyMessage: false,
      namePrev: null,
    );
  }

  /// Construye un widget separador de hora
  ChatMessage _buildTimeSeparator(DateTime time) {
    final timeText =
        "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";

    return ChatMessage(
      isRespondable: false,
      fn: fn,
      r: Respuesta(
        id: -2,
        comentario: timeText,
        fechaCreacion: time,
        nombres: "SEPARATOR_TIME",
      ),
      isMyMessage: false,
      namePrev: null,
    );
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

      var detail = await ccp.getChatComplete(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idPersonaValidacion: comunication.idPersonaValidacion,
          idcomunicacion: comunication.id!);

      _logger.w(
          "El idPersonaValidacion: ${comunication.idPersonaValidacion} pero al obtener el chat completo!");
      if (detail.ok) {
        // eliminar los animations contrller de meesagewidget
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();
        respuestas = detail.datos;

        isLoading.value = false;
        loadHistory();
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
          }
        }
        // });

        // Get.find<ComunicationsController>().coonicationsDontRead.refresh();
      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // saveError(
      //     action: "get",
      //     error: e.toString(),
      //     stackTrace: s.toString(),
      //     proceso: "getDetail comunication detail repre",
      //     token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      // await EasyLoading.dismiss();
    }
  }

  Future<bool> sendComunication(String text) async {
    try {
      if (text.isEmpty) {
        showSnackBar("esribe una respuesta", type: TypeSnackBar.warning);
        return false;
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return false;
      }
      // isLoading.value = true;
      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   status: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

      // var myResponse = Respuesta(comentario: text, subRespuestas: []);
      // responses.insert(0, myResponse);
      // textResponseController.clear();
      // showTextArea.value = false;

      var response = await ccp.sendResponseComunication(
          idEmisor: comunication.idEmisor!,
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!,
          idPersonaValidacion: comunication.idPersonaValidacion,
          comentario: text);

      _logger.w("El idPersonaValidacion: ${comunication.idPersonaValidacion}");
      if (response.ok) {
        // myResponse = Respuesta(
        //   id: response.datos!.id,
        //   comentario: textResponseController.text,
        // );

        // showSnackBar(
        //     response.observacion ?? "Respuesta registrada correctamente",
        //     type: TypeSnackBar.success);
        return true;
      } else {
        // responses.removeLast();

        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
        return false;
      }
    } catch (e, s) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail repre",
          token: dashboardController.modules.token);
      return false;
    } finally {
      // isLoading.value = false;
      // await EasyLoading.dismiss();
    }
  }

  void encolarResponse(Respuesta respuesta) {
    // Agregar la respuesta a la lista local
    respuestas.add(respuesta);

    // Determinar el nombre del mensaje anterior (el último en la lista visual)
    String? previousName;
    if (messagesWidget.isNotEmpty) {
      final previousMessage = messagesWidget.last;
      // Usar el nombre real del mensaje anterior
      previousName = previousMessage.r.nombres;
    }

    final isMyMsg = respuesta.respuestaDocente! ? false : true;

    // Agregar el nuevo mensaje al final de la UI (orden cronológico)
    messagesWidget.add(
      ChatMessage(
        isRespondable: !isMyMsg,
        fn: fn,
        r: respuesta,
        isMyMessage: isMyMsg,
        namePrev: previousName,
      ),
    );

    // ══════════════════════════════════════════════════════════════════════
    // ACTUALIZAR COMUNICACIÓN EN CONTROLADOR PRINCIPAL
    // ══════════════════════════════════════════════════════════════════════
    // Actualizar la comunicación en el controlador principal para mantener sincronización
    if (Get.isRegistered<ComunicationsController>()) {
      var comunicationsController = Get.find<ComunicationsController>();
      var comunicationIndex = comunicationsController.allComunications
          .indexWhere((element) => element.id == comunication.id);

      if (comunicationIndex != -1) {
        var comunicationToUpdate =
            comunicationsController.allComunications[comunicationIndex];

        // Crear nueva lista de respuestas con la respuesta añadida
        List<Respuesta> nuevasRespuestas =
            List.from(comunicationToUpdate.respuestas ?? []);
        nuevasRespuestas.add(respuesta);

        // Crear nueva instancia con las respuestas actualizadas usando copyWith
        var updatedComunication = comunicationToUpdate.copyWith(
          respuestas: nuevasRespuestas,
        );

        // Reemplazar en la lista
        comunicationsController.allComunications[comunicationIndex] =
            updatedComunication;

        // Actualizar la instancia local
        comunication = updatedComunication;

        // Refrescar la lista para actualizar la UI
        comunicationsController.allComunications.refresh();

        print(
            '🔥 [CHAT SYNC] Comunicación actualizada en controlador principal');
        print('   📧 ID: ${comunication.id}');
        print(
            '   💬 Total respuestas: ${comunication.respuestas?.length ?? 0}');
      }
    }
  }

  /// Refresca los mensajes del chat en tiempo real
  /// Útil para actualizar la conversación cuando se reciben notificaciones
  Future<void> refreshMessages() async {
    try {
      print('🔥 [CHAT REFRESH] Refrescando mensajes en tiempo real...');

      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        print('❌ [CHAT REFRESH] Sin conexión a internet');
        return;
      }

      var detail = await ccp.getChatComplete(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!);

      if (detail.ok) {
        // Eliminar controllers de mensajes existentes
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();

        // Cargar nuevos datos
        respuestas = detail.datos;
        loadHistory();

        print('✅ [CHAT REFRESH] Mensajes actualizados en tiempo real');
        print('   💬 Total mensajes: ${respuestas.length}');
      } else {
        print(
            '❌ [CHAT REFRESH] Error al obtener mensajes: ${detail.observacion}');
      }
    } catch (e) {
      print('❌ [CHAT REFRESH] Excepción: $e');
    }
  }

  @override
  void onClose() {}
}
