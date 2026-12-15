import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Appearance has its own store so signing out does not reset the preference.
class ThemeController extends GetxController {
  ThemeController(this._storage)
      : mode = (_storage.read<String>('theme') == 'dark'
                ? ThemeMode.dark
                : ThemeMode.light)
            .obs;

  final GetStorage _storage;
  final Rx<ThemeMode> mode;

  Future<void> toggle() async {
    final next =
        mode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    mode.value = next;
    Get.changeThemeMode(next);
    try {
      await _storage.write('theme', next == ThemeMode.dark ? 'dark' : 'light');
    } catch (error) {
      debugPrint('No se pudo guardar la apariencia: $error');
    }
  }
}
