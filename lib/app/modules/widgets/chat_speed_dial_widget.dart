import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';

/// Widget de botón flotante con animación para módulo de comunicaciones
/// 
/// Proporciona dos opciones:
/// 1. Crear Comunicación (funcionalidad existente)
/// 2. Abrir Chats (nueva funcionalidad P2P)
class ChatSpeedDialWidget extends StatelessWidget {
  final bool isPersonal;

  const ChatSpeedDialWidget({
    super.key,
    required this.isPersonal,
  });

  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      // Configuración de animación
      animatedIcon: AnimatedIcons.add_event,
      animatedIconTheme: const IconThemeData(size: 25.0),
      
      // Configuración de apariencia
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Get.theme.colorScheme.surface,
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      
      // Configuración de espaciado
      spacing: 10,
      spaceBetweenChildren: 7,
      childrenButtonSize: const Size(43, 53),
      buttonSize: const Size(51, 51),
      
      // Configuración de comportamiento
      closeManually: false,
      curve: Curves.easeInOut,
      overlayColor: Colors.black,
      overlayOpacity: 0.4,
      
      // Tooltip
      tooltip: 'Opciones de Comunicación',
      heroTag: 'chat-speed-dial-hero-tag',
      
      children: [
        // Opción 1: Crear Comunicación (existente)
        SpeedDialChild(
          child: Icon(
            Icons.edit_outlined,
            size: 22,
            color: Get.theme.colorScheme.onSurface,
          ),
          backgroundColor: Get.theme.colorScheme.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 4,
          label: 'Crear Comunicación',
          labelWidget: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              'Crear Comunicación',
              style: TextStyle(
                color: Get.theme.colorScheme.onSurface,
                fontSize: Get.height < 750 ? 13 : 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onTap: () => _navigateToCreateCommunication(),
        ),
        
        // Opción 2: Abrir Chats (nuevo)
        SpeedDialChild(
          child: Icon(
            Icons.chat_outlined,
            size: 22,
            color: Get.theme.colorScheme.onSurface,
          ),
          backgroundColor: Get.theme.colorScheme.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 4,
          label: 'Abrir Chats',
          labelWidget: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              'Abrir Chats',
              style: TextStyle(
                color: Get.theme.colorScheme.onSurface,
                fontSize: Get.height < 750 ? 13 : 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onTap: () => _navigateToChatList(),
        ),
      ],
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

  /// Navega a la vista de lista de chats (nueva funcionalidad)
  void _navigateToChatList() {
    // TODO: Implementar en Fase 1 - Vista base
    Get.toNamed(Routes.chatList);
  }
}
