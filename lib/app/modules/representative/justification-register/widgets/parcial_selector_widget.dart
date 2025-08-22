import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Widget para seleccionar parciales con skeleton loading
class ParcialSelectorWidget extends StatelessWidget {
  final List<ParcialInfo> parciales;
  final ParcialInfo? selectedParcial;
  final Function(ParcialInfo?) onChanged;
  final bool isLoading;
  final bool enabled;

  const ParcialSelectorWidget({
    super.key,
    required this.parciales,
    this.selectedParcial,
    required this.onChanged,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: Get.height < 750 ? 13 : 15,
      fontWeight: FontWeight.w400,
      color: Get.theme.colorScheme.onPrimary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Parcial", style: style),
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
                : Get.theme.colorScheme.surface.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: enabled
                  ? Get.theme.colorScheme.outline.withOpacity(0.3)
                  : Get.theme.colorScheme.outline.withOpacity(0.1),
              ),
            ),
            child: isLoading
                ? Container(
                    height: 20,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.onSurface.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )
                : DropdownButtonHideUnderline(
                    child: DropdownButton<ParcialInfo>(
                      value: selectedParcial,
                      hint: Text(
                        parciales.isEmpty
                            ? "No hay parciales disponibles"
                            : "Seleccionar parcial",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 13 : 15,
                          color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                      isExpanded: true,
                      onChanged: enabled && parciales.isNotEmpty ? onChanged : null,
                      items: parciales.map((ParcialInfo parcial) {
                        return DropdownMenuItem<ParcialInfo>(
                          value: parcial,
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  parcial.nombre,
                                  style: TextStyle(
                                    fontSize: Get.height < 750 ? 13 : 15,
                                    color: Get.theme.colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              // FIX: Verificar ambas condiciones para mostrar "Actual"
                              if (parcial.enCurso && parcial.estadoParcial == "ABIERTO")
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Get.theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "Actual",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Get.theme.colorScheme.onPrimary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ),
        if (selectedParcial != null)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              "Rango: ${_formatDate(selectedParcial!.fechaInicio)} - ${_formatDate(selectedParcial!.fechaFin)}",
              style: TextStyle(
                fontSize: Get.height < 750 ? 11 : 12,
                color: Get.theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }
}
