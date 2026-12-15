import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Widget especializado para el dropdown de parciales en justificaciones
/// 
/// Maneja estados de carga, error y datos normales con skeleton
/// Resultado: dropdown consistente con el diseño de la app
class PartialsDropdownWidget extends StatelessWidget {
  const PartialsDropdownWidget({
    super.key,
    required this.partials,
    required this.selectedValue,
    required this.isLoading,
    required this.hasError,
    this.onChanged,
  });

  final List<ParcialInfo> partials;
  final String selectedValue;
  final bool isLoading;
  final bool hasError;
  final Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    // Si está cargando, mostrar skeleton
    if (isLoading) {
      return _buildSkeletonDropdown();
    }

    // Si hay error o no hay parciales, mostrar dropdown deshabilitado
    if (hasError || partials.isEmpty) {
      return _buildDisabledDropdown();
    }

    // Dropdown normal con datos
    return _buildNormalDropdown();
  }

  String nombreDeParcial(ParcialInfo parcial) {
    return "${parcial.modalidadDetalle} - ${parcial.nombre}";
  }

  /// Construye el skeleton del dropdown mientras carga
  Widget _buildSkeletonDropdown() {
    return Skeletonizer(
      enabled: true,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.surface. withValues(alpha: 0.1),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Cargando parciales...",
                style: TextStyle(
                  color: Get.theme.colorScheme.primaryContainer,
                  fontSize: Get.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              color: Get.theme.colorScheme.onPrimary,
              size: 35,
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el dropdown deshabilitado para errores o sin datos
  Widget _buildDisabledDropdown() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface. withValues(alpha: 0.3),
        border: Border.all(
          color: Get.theme.colorScheme.outline. withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              hasError ? "Error al cargar parciales" : "Seleccionar un parcial",
              style: TextStyle(
                color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
                fontSize: Get.height < 750 ? 12 : 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(
            Icons.arrow_drop_down_rounded,
            color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
            size: 35,
          ),
        ],
      ),
    );
  }

  /// Construye el dropdown normal con datos
  Widget _buildNormalDropdown() {
    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        contentPadding: EdgeInsets.all(10),
      ),
      borderRadius: BorderRadius.circular(10),
      isExpanded: true,
      alignment: Alignment.center,
      iconEnabledColor: Get.theme.colorScheme.onPrimary,
      icon: const Icon(Icons.arrow_drop_down_rounded),
      iconSize: 35,
      style: TextStyle(
        color: Get.theme.colorScheme.primary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      selectedItemBuilder: (context) {
        return partials
            .map((partial) => Text(
                  nombreDeParcial(partial),
                  style: TextStyle(
                    color: Get.theme.colorScheme.primaryContainer,
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 12
                            : 14,
                    fontWeight: FontWeight.w600,
                    overflow: TextOverflow.fade,
                  ),
                  maxLines: 2,
                  softWrap: false,
                ))
            .toList();
      },
      menuMaxHeight: 300,
      value: selectedValue,
      items: partials
          .map((partial) => DropdownMenuItem<String>(
                value: partial.id.toString(),
                child: ContainerTag(
                  color: Get.isDarkMode
                      ? Get.theme.colorScheme.surfaceContainerHigh
                      : const Color(0xFFEBECF0),
                  tag: selectedValue == partial.id.toString(),
                  child: Text(
                    nombreDeParcial(partial),
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: Get.theme.colorScheme.onSurface,
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 2,
                    softWrap: true,
                  ),
                ),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}
