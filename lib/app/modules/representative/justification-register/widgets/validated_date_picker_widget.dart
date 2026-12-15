import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Widget personalizado para selección de fechas con validaciones
class ValidatedDatePickerWidget extends StatelessWidget {
  final String label;
  final String selectedDate;
  final VoidCallback onTap;
  final bool Function(DateTime)? validateDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool enabled;

  const ValidatedDatePickerWidget({
    super.key,
    required this.label,
    required this.selectedDate,
    required this.onTap,
    this.validateDate,
    this.firstDate,
    this.lastDate,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: Get.height < 750 ? 13 : 15,
            fontWeight: FontWeight.w400,
            color: Get.theme.colorScheme.onPrimary,
          ),
        ),
        SizedBox(height: Get.height < 750 ? 3 : 5),
        GestureDetector(
          onTap: enabled ? onTap : null,
          child: Container(
            height: Get.height < 750 ? 48 : 50,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate.isEmpty ? "Seleccionar fecha" : selectedDate,
                  style: TextStyle(
                    fontSize: Get.height < 750 ? 13 : 15,
                    fontWeight: FontWeight.w400,
                    color: selectedDate.isEmpty 
                      ? Get.theme.colorScheme.onSurface. withValues(alpha: 0.6)
                      : Get.theme.colorScheme.onSurface,
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  size: Get.height < 750 ? 18 : 20,
                  color: enabled
                    ? Get.theme.colorScheme.primary
                    : Get.theme.colorScheme.onSurface. withValues(alpha: 0.4),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
