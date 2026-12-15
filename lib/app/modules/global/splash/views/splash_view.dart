import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/modules/widgets/elize_access_pattern.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).brightness == Brightness.light) {
      return ElizeLightPattern(
          showThemeToggle: false,
          panel: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Su comunidad, más cerca.',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Text('Preparando su espacio institucional.',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 24),
              Obx(() => controller.loading.value
                  ? const LinearProgressIndicator(semanticsLabel: 'Cargando')
                  : const SizedBox(height: 4)),
            ],
          ));
    }
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(children: [
            const Spacer(),
            const ElizeGlass(
                padding: EdgeInsets.all(32),
                child: LogoWidget(height: 52, width: 230)),
            const SizedBox(height: 32),
            Text('Tu comunidad educativa, siempre conectada.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            Obx(() => controller.loading.value
                ? Semantics(
                    label: 'Cargando',
                    child: LinearProgressIndicator(minHeight: 3))
                : const SizedBox(height: 3)),
            const Spacer(),
            Text('Desarrollado por Elize C.L.',
                style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
      ),
    );
  }
}
