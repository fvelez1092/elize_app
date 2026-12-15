import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';

/// Widget de botón flotante con animación para módulo de comunicaciones
///
/// Replicado del diseño de SpeedDialPersonalWidget del dashboard con:
/// - Mismo estilo visual y comportamiento
/// - Sub-botones con bordes rectangulares redondeados
/// - Ícono de menú/close
/// - Colores y espaciado consistentes
class ChatSpeedDialWidget extends StatelessWidget {
  final bool isPersonal;

  const ChatSpeedDialWidget({
    super.key,
    required this.isPersonal,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SpeedDial(
      // Configuración de animación - igual que dashboard
      animatedIcon: AnimatedIcons.menu_close,
      animatedIconTheme: const IconThemeData(size: 25.0),

      // Configuración de apariencia - igual que dashboard
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      // Configuración de espaciado - igual que dashboard
      spacing: 10,
      spaceBetweenChildren: 7,
      childrenButtonSize: const Size(43, 53),
      buttonSize: const Size(51, 51),

      // Configuración de comportamiento - igual que dashboard
      closeManually: false,
      curve: Curves.bounceIn,
      overlayColor: Colors.black,
      overlayOpacity: 0.32,

      // Configuración de eventos
      onOpen: () {},
      onClose: () {},

      tooltip: 'Opciones de Comunicación',
      heroTag: 'chat-speed-dial-hero-tag',

      children: [
        // Opción 1: Crear Comunicación (existente) - estilo dashboard
        SpeedDialChild(
          child: Icon(
            Icons.edit_outlined,
            size: 25,
            color: Get.theme.colorScheme.onSurface,
          ),
          backgroundColor:
              dark ? scheme.surfaceContainerHigh : const Color(0xFFFFF5E9),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 0,
          label: 'Crear Comunicación',
          labelWidget: Container(
            margin: const EdgeInsets.only(right: 10),
            child: ElizeGlass(
              blur: true,
              highContrast: true,
              radius: 12,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                'Crear Comunicación',
                style: TextStyle(
                  color: scheme.onSurface,
                  fontSize: Get.height < 750 ? 13 : 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          visible: true,
          onTap: () => _navigateToCreateCommunication(),
        ),

        // Opción 2: Chats Activos (migrado de chat P2P a comunicaciones activas)
        // SpeedDialChild(
        //   child: Icon(
        //     Icons.chat_bubble_outline,
        //     size: 25,
        //     color: ColorsApp.black,
        //   ),
        //   backgroundColor: ColorsApp.speelchildColor,
        //   shape:
        //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        //   elevation: 0,
        //   label: 'Chats Activos',
        //   labelWidget: Container(
        //     margin: const EdgeInsets.only(right: 10),
        //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        //     child: Text(
        //       'Conversaciones Activas',
        //       style: TextStyle(
        //         color: Get.theme.colorScheme.onPrimary,
        //         fontSize: Get.height < 750 ? 13 : 15,
        //         fontWeight: FontWeight.w700,
        //       ),
        //       textAlign: TextAlign.center,
        //     ),
        //   ),
        //   visible: true,
        //   onTap: () => _navigateToActiveChats(),
        // ),

        // NOTA: Opción "Chats Individuales" removida para el personal
        // El personal accede a chats individuales SOLO desde el detalle de comunicaciones específicas
        // que incluyen el idEstudiante requerido, no desde el módulo general de comunicaciones
      ],

      // Ícono principal - usar + como en dashboard
      child: const Icon(Icons.add),
    );
  }

  /// Navega a la vista de crear comunicación
  void _navigateToCreateCommunication() {
    if (isPersonal) {
      // Para personal: pasar argumento del tipo de comunicación
      if (Get.isRegistered<PersonalComunicationController>()) {
        final controller = Get.find<PersonalComunicationController>();
        Get.toNamed(
          Routes.personalCreateComunication,
          arguments: controller.isPersonal,
        );
      }
    } else {
      // Para representante: navegar directamente
      Get.toNamed(Routes.createComunication);
    }
  }

  /// Navega a la vista de chats activos (comunicaciones activas)
  //void _navigateToActiveChats() {
  //  Get.toNamed(Routes.activeChats);
  //}
}
