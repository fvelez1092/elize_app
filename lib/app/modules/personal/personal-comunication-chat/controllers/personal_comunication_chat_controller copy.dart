// import 'package:elize/app/data/global_memory.dart';
// import 'package:elize/app/helper.dart';
// import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
// import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
// import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
// import 'package:elize/app/modules/personal/individual-chats-list/controllers/individual_chats_controller.dart';
// import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
// import 'package:elize/app/modules/utils/my_const.dart';
// import 'package:elize/app/modules/widgets/alerts.dart';
// import 'package:elize/app/services/connecction_subscription_controller.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:logger/logger.dart';
// 
// Logger logger = Logger(); 
// 
// /// Controller para la gestión del chat de comunicaciones personales.
// /// Maneja el intercambio de mensajes entre docentes/administrativos y estudiantes/representantes.
// ///
// /// Funcionalidades principales:
// /// - Carga de historial de mensajes
// /// - Envío de respuestas
// /// - Auto-scroll y gestión de UI reactiva
// /// - Estados de carga y validaciones
// class PersonalComunicationChatController extends GetxController {
//   // Estados reactivos
//   /// Indica si el chat está cargando datos iniciales
//   final isLoading = true.obs;
// 
//   /// Indica si se está enviando un mensaje actualmente
//   final isSending = false.obs;
// 
//   /// ID del mensaje seleccionado para responder (-1 = ninguno seleccionado)
//   final idResponseSelected = (-1).obs;
// 
//   /// Lista reactiva de widgets de mensajes para mostrar en el chat
//   final messagesWidget = <ChatMessage>[].obs;
// 
//   /// El id del estudiante actual - extraído de forma segura de los argumentos
//   late int idPersonaEstudiante;
// 
//   /// Helper para verificar si idPersonaEstudiante ya fue inicializado
//   bool _isIdPersonaEstudianteInitialized = false;
// 
//   /// Setter seguro para idPersonaEstudiante que previene múltiples inicializaciones
//   void _setIdPersonaEstudiante(int value) {
//     if (!_isIdPersonaEstudianteInitialized) {
//       idPersonaEstudiante = value;
//       _isIdPersonaEstudianteInitialized = true;
//       logger.i('✅ idPersonaEstudiante inicializado: $value');
//     } else {
//       logger.w(
//           '⚠️ Intento de re-inicializar idPersonaEstudiante ignorado. Valor actual: $idPersonaEstudiante, Valor intentado: $value');
//     }
//   }
// 
//   // Controllers de UI
//   /// Controller para auto-scroll del ListView de mensajes
//   final scrollController = ScrollController();
// 
//   /// FocusNode para el campo de texto de entrada
//   FocusNode fc = FocusNode();
// 
//   // Dependencias y datos
//   /// Provider para las operaciones de chat
//   late PersonalComunicationProvider pcp;
// 
//   /// Comunicación actual en el chat
//   late PersonalComunication comunication;
// 
//   /// Lista de respuestas cargadas desde el servidor
//   List<Respuesta> respuestas = [];
// 
//   PersonalComunicationChatController({required this.pcp});
// 
//   /// Determina si la comunicación es de tipo "recibida" (categoría 1)
//   /// Las comunicaciones recibidas permiten responder sin seleccionar mensaje previo
//   get isRecibida => comunication.idcategoria == 1;
// 
//   @override
//   void onInit() {
//     // ✅ MANEJO SEGURO: Detectar el tipo de argumento recibido
//     final arguments = Get.arguments;
// 
//     logger.i('🔍 [PersonalComunicationChatController] Tipo de argumento recibido: ${arguments.runtimeType}');
//     logger.i('🔍 [PersonalComunicationChatController] Contenido: $arguments');
// 
//     // ✅ DEBUGGING: Si es PersonalComunication directo, verificar todos los campos importantes
//     if (arguments is PersonalComunication) {
//       logger.i('''🔍 [DEBUGGING] PersonalComunication COMPLETO:
//          • idEncabezado: ${arguments.idEncabezado}
//          • asunto: "${arguments.asunto}"
//          • detalle: "${arguments.detalle}"
//          • idemisor: ${arguments.idemisor}
//          • isPersonal: ${arguments.isPersonal}
//          • comunicacionesDetalle length: ${arguments.comunicacionesDetalle?.length ?? 0}
//          • totalReceptores: ${arguments.totalReceptores}''');
//     }
// 
//     if (arguments is ComunicationChatData) {
//       // ✅ Argumento correcto desde navegación normal
//       comunication = arguments.comunicacion;
//       _setIdPersonaEstudiante(arguments.idPersonaEstudiante);
//       logger.i('📨 [PersonalComunicationChatController] Argumentos desde ComunicationChatData');
//     } else if (arguments is PersonalComunication) {
//       // ✅ Argumento desde notificación - necesitamos extraer idPersonaEstudiante
//       comunication = arguments;
// 
//       logger.i(
//           '''🔍 [PersonalComunicationChatController] DEBUGGING PersonalComunication directo:
//          • idEncabezado: ${arguments.idEncabezado}
//          • asunto: ${arguments.asunto}
//          • detalle: ${arguments.detalle}
//          • idemisor: ${arguments.idemisor}
//          • comunicacionesDetalle: ${arguments.comunicacionesDetalle?.length ?? 0} elementos
//          • Primera detail idreceptor2: ${arguments.comunicacionesDetalle?.isNotEmpty == true ? arguments.comunicacionesDetalle![0].idreceptor2 : 'N/A'}''');
// 
//       // Para notificaciones, buscamos el idreceptor2 del primer destinatario válido
//       final comunicacionesDetalle = arguments.comunicacionesDetalle ?? [];
//       ComunicacionesDetalle? validDestination;
// 
//       // ✅ DEBUGGING: Mostrar todos los detalles para encontrar el problema
//       logger.i('🔍 [DEBUG] Analizando comunicacionesDetalle:');
//       for (int i = 0; i < comunicacionesDetalle.length; i++) {
//         final detalle = comunicacionesDetalle[i];
//         logger.i('''
//                   [$i] receptor: ${detalle.receptor}
//                   [$i] idreceptor2: ${detalle.idreceptor2}
//                   [$i] receptor2: ${detalle.receptor2}''');
//       }
// 
//       // Buscar un destinatario con idreceptor2 válido de forma segura
//       if (comunicacionesDetalle.isNotEmpty) {
//         try {
//           validDestination = comunicacionesDetalle.firstWhere(
//             (detalle) =>
//                 detalle.idreceptor2 != null && detalle.idreceptor2! > 0,
//           );
//         } catch (e) {
//           // Si no hay ninguno válido, usar el primero disponible
//           validDestination = comunicacionesDetalle.first;
//           logger.w(
//               '⚠️ No hay destinatarios válidos, usando el primero: idreceptor2 = ${validDestination.idreceptor2}');
//         }
//       }
// 
//       _setIdPersonaEstudiante(validDestination?.idreceptor2 ?? 0);
//       if (idPersonaEstudiante == 0) {
//         // En este caso, podemos usar el idemisor como fallback para chats personales
//         _setIdPersonaEstudiante(arguments.idemisor ?? 0);
//       }
//     } else if (arguments.runtimeType.toString() == 'ModulesResponse') {
//       // ✅ CASO ESPECIAL: ModulesResponse heredado del dashboard
//       logger.w(
//           '⚠️ [PersonalComunicationChatController] Detectado ModulesResponse - buscando datos de notificación');
// 
//       // Buscar los datos de notificación en GlobalMemory
//       final notificationData = GlobalMemory.to.dataNotification;
//       if (notificationData != null &&
//           notificationData.datos is PersonalComunication) {
//         logger.i(
//             '🔧 [PersonalComunicationChatController] Usando datos de notificación encontrados');
//         comunication = notificationData.datos as PersonalComunication;
// 
//         // Extraer idPersonaEstudiante de forma segura
//         final comunicacionesDetalle = comunication.comunicacionesDetalle ?? [];
//         ComunicacionesDetalle? validDestination;
// 
//         if (comunicacionesDetalle.isNotEmpty) {
//           try {
//             validDestination = comunicacionesDetalle.firstWhere(
//               (detalle) =>
//                   detalle.idreceptor2 != null && detalle.idreceptor2! > 0,
//             );
//           } catch (e) {
//             validDestination = comunicacionesDetalle.first;
//           }
//         }
// 
//         _setIdPersonaEstudiante(
//             validDestination?.idreceptor2 ?? comunication.idemisor ?? 0);
//         logger.i(
//             '''📨 [PersonalComunicationChatController] Extraído desde notificación:
//            • idEncabezado: ${comunication.idEncabezado}
//            • idPersonaEstudiante: $idPersonaEstudiante''');
//       } else {
//         logger.e(
//             '❌ [PersonalComunicationChatController] No se encontraron datos de notificación válidos');
//         showSnackBar('Error: No se encontraron datos de comunicación',
//             type: TypeSnackBar.error);
//         Get.back();
//         return;
//       }
//     } else {
//       // ✅ Tipo no soportado - error controlado
//       logger.e(
//           '''❌ [PersonalComunicationChatController] Tipo de argumento no soportado: ${arguments.runtimeType}
//       ❌ [PersonalComunicationChatController] Contenido del argumento: $arguments''');
// 
//       // Intentar extraer información útil si es un Map u otro tipo
//       if (arguments is Map) {
//         logger.e(
//             '❌ [PersonalComunicationChatController] Es un Map con keys: ${arguments.keys}');
//         // Si contiene una comunicación, extraerla
//         if (arguments.containsKey('comunicacion') &&
//             arguments['comunicacion'] is PersonalComunication) {
//           comunication = arguments['comunicacion'] as PersonalComunication;
//           _setIdPersonaEstudiante(
//               arguments['idPersonaEstudiante'] as int? ?? 0);
//           logger.i(
//               '🔧 [PersonalComunicationChatController] Extraído de Map - comunicación encontrada');
// 
//           // Continuar con la inicialización
//           logger.i(
//               '📨 [PersonalComunicationChatController] Inicializado correctamente desde Map:');
//           logger.i('   • idEncabezado: ${comunication.idEncabezado}');
//           logger.i('   • idPersonaEstudiante: $idPersonaEstudiante');
// 
//           // ✅ NUEVO: Determinar qué método usar basado en el contexto
//           if (idPersonaEstudiante > 0) {
//             // Es un chat individual - usar endpoint específico /respuestas
//             logger
//                 .i('🎯 Chat individual detectado - usando loadChatMessages()');
//             loadChatMessages();
//           } else {
//             // Es una comunicación normal - usar endpoint /detalle
//             logger.i('📄 Comunicación normal detectada - usando getDetail()');
//             getDetail();
//           }
// 
//           super.onInit();
//           return;
//         }
//       }
// 
//       // Si llegamos aquí, realmente no podemos manejar el argumento
//       showSnackBar(
//           'Error: Datos de comunicación inválidos - Tipo: ${arguments.runtimeType}',
//           type: TypeSnackBar.error);
//       Get.back();
//       return;
//     }
// 
//     logger.i(
//         '''📨 [PersonalComunicationChatController] Inicializado correctamente:
//        • idEncabezado: ${comunication.idEncabezado}
//        • idPersonaEstudiante: $idPersonaEstudiante''');
// 
//     // ✅ NUEVO: Determinar qué método usar basado en el contexto
//     if (idPersonaEstudiante > 0) {
//       // Es un chat individual - usar endpoint específico /respuestas
//       logger.i('🎯 Chat individual detectado - usando loadChatMessages()');
//       loadChatMessages();
//     } else {
//       // Es una comunicación normal - usar endpoint /detalle
//       logger.i('📄 Comunicación normal detectada - usando getDetail()');
//       getDetail();
//     }
//     super.onInit();
//   }
// 
//   // setearTikker(TickerProvider tp) {
//   //   this.tp = tp;
//   // }
// 
//   /// Convierte las respuestas del servidor en widgets de chat y los agrega a la lista
//   /// Con agrupación por fecha y hora para mejorar la experiencia de usuario
//   void loadHistory() async {
//     String? myName;
//     String? theOtherName;
//     String? previousName;
//     DateTime? previousDateTime;
//     final history = <ChatMessage>[];
// 
//     for (int i = 0; i < respuestas.length; i++) {
// 
//       final m = respuestas[i];
//       logger.i(''' 
//       [PersonalComunicationChatController] $i:
//       - m.nombres: ${m.nombres}
//       - m.respuestaDocente: ${m.respuestaDocente}
//       - m.comentario: ${m.comentario}
//       - m.fechaCreacion: ${m.fechaCreacion}
//       - m.id: ${m.id}
//       - m.idPersonaRepresentante: ${m.idPersonaRepresentante}
//       - m.subRespuestas: ${m.subRespuestas}
//       - m.foto: ${m.foto}
//       - m.idPersonaRepresentante: ${m.idPersonaRepresentante}
//       ''');
//       final isMyMsg = m.respuestaDocente == true ? true : false;
//       final currentDateTime = m.fechaCreacion ?? DateTime.now();
// 
//       // Determinar si necesitamos mostrar un separador de fecha/hora
//       //bool shouldShowDateSeparator =
//       //    _shouldShowDateSeparator(currentDateTime, previousDateTime);
//       //bool shouldShowTimeSeparator =
//       //    _shouldShowTimeSeparator(currentDateTime, previousDateTime, isMyMsg);
// 
//       // Agregar separador de fecha si es necesario
//       //if (shouldShowDateSeparator) {
//       //  history.add(_buildDateSeparator(currentDateTime));
//       //}
//       // Agregar separador de hora si es necesario (solo si no hay separador de fecha)
//       //else if (shouldShowTimeSeparator) {
//       //history.add(_buildTimeSeparator(currentDateTime));
//       //}
// 
//       // Determinar el nombre a mostrar
//       String currentDisplayName = isMyMsg ? "" : (m.nombres ?? "desconocido");
// 
//       //if (shouldShowDateSeparator || shouldShowTimeSeparator) {
//       //  nameToShow = null; // Resetear después de separador
//       //}
// 
//       final chatMessage = ChatMessage(
//         isRespondable: !isRecibida,
//         fn: fc,
//         subrespuestas: m.subRespuestas!.obs,
//         r: m,
//         idSelected: idResponseSelected,
//         isMyMessage: isMyMsg,
//         namePrev: currentDisplayName,
//       );
// 
//       history.add(chatMessage);
//       previousName = currentDisplayName;
//       previousDateTime = currentDateTime;
//     }
// 
//     // Insertar en orden inverso (más recientes primero)
//     for (var element in history.reversed) {
//       messagesWidget.insert(0, element);
//     }
//   }
// 
//   /// Determina si se debe mostrar un separador de fecha
//   /// Se muestra cuando cambia el día
//   bool _shouldShowDateSeparator(DateTime current, DateTime? previous) {
//     if (previous == null) return true;
// 
//     return current.day != previous.day ||
//         current.month != previous.month ||
//         current.year != previous.year;
//   }
// 
//   /// Determina si se debe mostrar un separador de hora
//   /// Se muestra cuando han pasado más de 5 minutos entre mensajes
//   bool _shouldShowTimeSeparator(
//       DateTime current, DateTime? previous, bool isMyMessage) {
//     if (previous == null) return false;
// 
//     // Si ya hay separador de fecha, no necesitamos separador de hora
//     if (_shouldShowDateSeparator(current, previous)) return false;
// 
//     // Mostrar separador si han pasado más de 5 minutos
//     final difference = current.difference(previous).inMinutes;
//     return difference >= 5;
//   }
// 
//   /// Construye un widget separador de fecha
//   ChatMessage _buildDateSeparator(DateTime date) {
//     String dateText;
//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);
//     final messageDate = DateTime(date.year, date.month, date.day);
// 
//     if (messageDate == today) {
//       dateText = "Hoy";
//     } else if (messageDate == today.subtract(const Duration(days: 1))) {
//       dateText = "Ayer";
//     } else {
//       dateText = "${date.day}/${date.month}/${date.year}";
//     }
// 
//     return ChatMessage(
//       isRespondable: false,
//       fn: fc,
//       subrespuestas: <Respuesta>[].obs,
//       r: Respuesta(
//         id: -1,
//         comentario: dateText,
//         fechaCreacion: date,
//         nombres: "SEPARATOR_DATE",
//         subRespuestas: [],
//       ),
//       isMyMessage: false,
//       namePrev: null,
//     );
//   }
// 
//   /// Construye un widget separador de hora
//   ChatMessage _buildTimeSeparator(DateTime time) {
//     final timeText =
//         "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
// 
//     return ChatMessage(
//       isRespondable: false,
//       fn: fc,
//       subrespuestas: <Respuesta>[].obs,
//       r: Respuesta(
//         id: -2,
//         comentario: timeText,
//         fechaCreacion: time,
//         nombres: "SEPARATOR_TIME",
//         subRespuestas: [],
//       ),
//       isMyMessage: false,
//       namePrev: null,
//     );
//   }
// 
//   /// Único, no usar otro método
//   /// Carga los mensajes del chat individual usando el endpoint correcto /respuestas
//   Future<void> loadChatMessages() async {
//     try {
//       isLoading.value = true;
// 
//       // ✅ FIX: Obtener idEmisor de forma segura
//       final idEmisor = GlobalMemory.to.institution.idpersona;
// 
//       logger.i(
//           '''🔍 [PersonalComunicationChatController] Cargando mensajes del chat:
//          • idEncabezado: ${comunication.idEncabezado}
//          • idPersonaEstudiante: $idPersonaEstudiante 
//          • idemisor: ${comunication.idemisor} 
//          • idEmisor (id del personal): $idEmisor''');
// 
//       final chatResponse = await pcp.getChatIndividual(
//         idComunicacion: comunication.idEncabezado!,
//         idPersonaEstudiante: idPersonaEstudiante,
//         idEmisor: idEmisor,
//         token: dashboardController.modules.token,
//       );
// 
//       if (chatResponse.ok == true) {
//         messagesWidget.clear();
//         respuestas.clear();
// 
//         // Convertir ChatIndividual a Respuesta para compatibilidad
//         if (chatResponse.datos?.isNotEmpty == true) {
//           respuestas = chatResponse.datos!.map((chatItem) {
//             return Respuesta(
//               id: chatItem.id,
//               comentario: chatItem.comentario,
//               fechaCreacion: chatItem.fechaCreacion,
//               nombres: chatItem.respuestaDocente
//                   ? chatItem.nombresDocente
//                   : chatItem.nombres,
//               respuestaDocente: chatItem.respuestaDocente,
//               idPersonaRepresentante: chatItem.idPersonaRepresentante,
//               subRespuestas: chatItem.subRespuestas.map((subResp) {
//                 return Respuesta(
//                   id: subResp.id,
//                   comentario: subResp.comentario,
//                   fechaCreacion: subResp.fechaCreacion,
//                   nombres: subResp.nombres,
//                   respuestaDocente: subResp.respuestaDocente,
//                   subRespuestas: [],
//                 );
//               }).toList(),
//             );
//           }).toList();
//         }
// 
//         logger.i('''📊 [PersonalComunicationChat] Mensajes del chat cargados:
//            • Total mensajes: ${respuestas.length}''');
// 
//         loadHistory();
//       } else {
//         logger
//             .e('❌ Error en la respuesta del chat: ${chatResponse.observacion}');
//         showSnackBar(chatResponse.observacion ?? 'Error al cargar los mensajes',
//             type: TypeSnackBar.warning);
//       }
//     } catch (e, s) {
//       logger.e('❌ Error cargando mensajes del chat: $e');
//       if (kDebugMode) {
//         print(e);
//       }
//       showSnackBar(unexpectedError, type: TypeSnackBar.error);
//       saveError(
//           action: "loadChatMessages",
//           error: e.toString(),
//           stackTrace: s.toString(),
//           proceso: "loadChatMessages personal chat",
//           token: dashboardController.modules.token);
//     } finally {
//       isLoading.value = false;
//     }
//   }
// 
//   /// Carga el historial de mensajes de la comunicación actual desde el servidor
//   ///
//   /// ⚠️ MÉTODO LEGACY: Solo se mantiene para compatibilidad.
//   /// El método preferido es loadChatMessages() que usa el endpoint /respuestas
//   Future<void> getDetail() async {
//     try {
//       isLoading.value = true;
// 
//       logger.i('''🔍 [PersonalComunicationChatController] Iniciando getDetail:
//          idEncabezado: ${comunication.idEncabezado}
//          isPersonal: ${(comunication.isPersonal ?? false) ? 1 : 0}
//          idPersonaEstudiante: $idPersonaEstudiante
//          idCategoria: ${comunication.idcategoria}
//          idemisor: ${comunication.idemisor}''');
// 
//       var response = await pcp.getDetailComunication(
//         idEncabezado: comunication.idEncabezado!,
//         isPersonal: (comunication.isPersonal ?? false) ? 1 : 0,
//         idCategoria: comunication.idcategoria ?? 0,
//         idemisor: comunication.idemisor ?? 0,
//         token: dashboardController.modules.token,
//       );
//       if (response.ok == true) {
//         // for (var element in messagesWidget) {
//         //   element.animationController?.dispose();
//         // }
//         messagesWidget.clear();
//         respuestas.clear();
// 
//         // Extraer respuestas del primer objeto de la lista
//         if (response.datos?.isNotEmpty == true) {
//           respuestas = response.datos!.first.respuestas ?? [];
//         }
// 
//         isLoading.value = false;
// 
//         // 📝 Imprimir cada elemento de los datos de forma legible
//         logger.i('''📊 [PersonalComunicationChat] Detalle de respuesta recibida:
//            • Total elementos en datos: ${response.datos?.length ?? 0}''');
// 
//         if (response.datos?.isNotEmpty == true) {
//           for (int i = 0; i < response.datos!.length; i++) {
//             final comunicacion = response.datos![i];
//             logger.i('''
//                 📋 Comunicación [$i]:
//                 • idEncabezado: ${comunicacion.idEncabezado}
//                 • asunto: ${comunicacion.asunto}
//                 • idcategoria: ${comunicacion.idcategoria}
//                 • Total respuestas: ${comunicacion.respuestas?.length ?? 0}''');
// 
//             // Mostrar algunas respuestas si existen
//             if (comunicacion.respuestas?.isNotEmpty == true) {
//               logger.i('      🗨️ Primeras respuestas:');
//               final respuestasAMostrar = comunicacion.respuestas!.take(3);
//               for (int j = 0; j < respuestasAMostrar.length; j++) {
//                 final resp = respuestasAMostrar.elementAt(j);
//                 logger.i(
//                     '         [$j] ID: ${resp.id} | nombres: ${resp.nombres} | comentario: ${resp.comentario?.substring(0, resp.comentario!.length > 50 ? 50 : resp.comentario!.length)}${resp.comentario!.length > 50 ? '...' : ''}');
//               }
//               if (comunicacion.respuestas!.length > 3) {
//                 logger.i(
//                     '         ... y ${comunicacion.respuestas!.length - 3} respuestas más');
//               }
//             }
//           }
//         }
// 
//         loadHistory();
//       } else {
//         if (response.exit == true && GlobalMemory.to.isLogout == false) {
//           logout(text: response.observacion);
//         } else {
//           showSnackBar(response.observacion, type: TypeSnackBar.warning);
//         }
//       }
//     } catch (e, s) {
//       if (kDebugMode) {
//         print(e);
//       }
//       showSnackBar(unexpectedError, type: TypeSnackBar.error);
//       saveError(
//           action: "get",
//           error: e.toString(),
//           stackTrace: s.toString(),
//           proceso: "fetchDetail comunication_detail personal",
//           token: dashboardController.modules.token);
//     } finally {
//       isLoading.value = false;
//     }
//   }
// 
//   /// Envía una respuesta al chat actual
//   ///
//   /// [text] Contenido del mensaje a enviar
//   ///
//   /// Returns: [List] con [bool success, int? messageId]
//   /// - [0]: true si se envió correctamente, false en caso de error
//   /// - [1]: ID del mensaje (solo si hay error para restaurar selección)
//   Future<List> sendComunication(String text) async {
//     var idRespuestaAux = idResponseSelected.value;
//     try {
// 
//       idResponseSelected.value = -1;
//       if (text.isEmpty) {
//         showSnackBar("escribe una respuesta", type: TypeSnackBar.warning);
//         return [false];
//       }
//       final conecction = ConnectionSubscriptionController.to.status.value;
//       if (conecction == ConnecctionStatus.offline) {
//         showSnackBar('¡No tienes conexión a internet!',
//             type: TypeSnackBar.warning);
//         return [false];
//       }
// 
//       // Indicar que se está enviando
//       isSending.value = true;
// 
//       var resStudenOrRepre = respuestas.firstWhereOrNull((element) => element.id == idRespuestaAux);
// 
//       // ✅ FIX: Obtener idEmisor de forma segura
//       final idEmisor = comunication.idemisor ?? GlobalMemory.to.institution.idpersona;
// 
//       logger.w('''Aquí se está enviando el memnsaje, en teoría, no?.. 
//       Mensaje: $text
//       idEmisor: $idEmisor
//       idPersonaEstudiante: $idPersonaEstudiante
//       idPersonaRepresentante: ${resStudenOrRepre?.idPersonaRepresentante ?? 0}
//       idPersonaRepresentatne nuevo: ${comunication.idemisor ?? 0}
//       idComunicacion: ${comunication.idEncabezado}
//       idRespuesta: $idRespuestaAux
//       ''');
// 
//       var response = await pcp.sendResponseComunication(
//           idEmisor: idEmisor,
//           idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
//           idPersonaEstudiante: idPersonaEstudiante,
//           idPersonaRepresentante: comunication.idemisor ?? 0,
//           token: dashboardController.modules.token,
//           idcomunicacion: comunication.idEncabezado!,
//           comentario: text,
//           idRespuesta: idRespuestaAux);
// 
//       if (response.ok == true) {
//         // Auto-scroll después de enviar exitosamente
//         scrollToTop();
//         return [true];
//       } else {
//         if (response.exit == true && GlobalMemory.to.isLogout == false) {
//           logout(text: response.observacion);
//         } else {
//           showSnackBar(response.observacion, type: TypeSnackBar.warning);
//         }
//         return [false, idRespuestaAux];
//       }
//     } catch (e, s) {
//       logger.e('❌ [sendComunication] Excepción: $e');
//       if (kDebugMode) {
//         print(e);
//       }
//       showSnackBar(unexpectedError, type: TypeSnackBar.error);
//       saveError(
//           action: "send",
//           error: e.toString(),
//           stackTrace: s.toString(),
//           proceso: "sendResponse comunication chat personal",
//           token: dashboardController.modules.token);
//       return [false, idRespuestaAux];
//     } finally {
//       isSending.value = false;
//     }
//   }
// 
//   /// Agrega una nueva respuesta recibida en tiempo real al chat
//   /// Utilizado para notificaciones push o actualizaciones automáticas
//   ///
//   /// [respuesta] Nueva respuesta a mostrar en el chat
//   void encolarResponse(Respuesta respuesta) {
//     respuestas.add(respuesta);
//     messagesWidget.insert(
//       0,
//       ChatMessage(
//         isRespondable: !isRecibida,
//         subrespuestas: respuesta.subRespuestas!.obs,
//         fn: fc,
//         idSelected: idResponseSelected,
//         r: respuesta,
//         isMyMessage: false,
//       ),
//     );
//     scrollToTop();
//   }
// 
//   /// Hace scroll automático hacia el mensaje más reciente (parte superior)
//   /// Se ejecuta después de enviar mensajes o recibir nuevas respuestas
//   void scrollToTop() {
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0.0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
// 
//   @override
//   void onClose() {
//     scrollController.dispose();
//     fc.dispose();
//     super.onClose();
//   }
// }
// 