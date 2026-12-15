import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Widget para seleccionar clases con skeleton loading
class ClaseSelectorWidget extends StatelessWidget {
  final List<ClaseInfo> clases;
  final ClaseInfo? selectedClase;
  final Function(ClaseInfo?) onChanged;
  final bool isLoading;
  final bool enabled;

  const ClaseSelectorWidget({
    super.key,
    required this.clases,
    this.selectedClase,
    required this.onChanged,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final style = TextStyle(
      fontSize: Get.height < 750 ? 13 : 15,
      fontWeight: FontWeight.w400,
      color: Get.theme.colorScheme.onPrimary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Materia", style: style),
        SizedBox(height: Get.height < 750 ? 3 : 5),
        Skeletonizer(
          enabled: isLoading,
          child: Container(
            height: Get.height < 750 ? 48 : 50,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: enabled 
                ? Get.theme.colorScheme.surface
                : Get.theme.colorScheme.surface. withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: enabled
                  ? Get.theme.colorScheme.outline. withValues(alpha: 0.3)
                  : Get.theme.colorScheme.outline. withValues(alpha: 0.1),
              ),
            ),
            child: isLoading
                ? Container(
                    height: 20,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )
                : DropdownButtonHideUnderline(
                    child: DropdownButton<ClaseInfo>(
                      value: selectedClase,
                      hint: Text(
                        clases.isEmpty
                            ? "No hay clases disponibles"
                            : "Seleccionar materia",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 13 : 15,
                          color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
                        ),
                      ),
                      isExpanded: true,
                      onChanged: enabled && clases.isNotEmpty ? onChanged : null,
                      items: clases.map((ClaseInfo clase) {
                        return DropdownMenuItem<ClaseInfo>(
                          value: clase,
                          child: Text(
                            clase.asignatura,
                            style: TextStyle(
                              fontSize: Get.height < 750 ? 13 : 15,
                              color: Get.theme.colorScheme.onSurface,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ),
        if (!enabled && clases.isEmpty && !isLoading)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              "Primero selecciona un parcial",
              style: TextStyle(
                fontSize: Get.height < 750 ? 11 : 12,
                color: Get.theme.colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }
}
