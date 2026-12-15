import 'package:elize/app/modules/global/login/controllers/login_controller.dart';
import 'package:elize/app/modules/global/login/widgets/card_form.dart';
import 'package:elize/app/modules/widgets/elize_access_pattern.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) =>
      _LoginExperience(controller: controller);
}

class _LoginExperience extends StatefulWidget {
  const _LoginExperience({required this.controller});
  final LoginController controller;

  @override
  State<_LoginExperience> createState() => _LoginExperienceState();
}

class _LoginExperienceState extends State<_LoginExperience> {
  bool credentials = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (credentials) {
      return ElizeAccessSheet(
        title: 'Iniciar sesión',
        description:
            'Ingrese su cédula o pasaporte y la contraseña de su cuenta institucional.',
        onBack: theme.brightness == Brightness.light
            ? () => setState(() => credentials = false)
            : null,
        scrollController: widget.controller.scrollController,
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ElizeAccessNote(
              icon: Icons.lock_outline_rounded,
              text:
                  'Sus credenciales se usan para proteger el acceso a su cuenta y servicios institucionales.',
            ),
            const SizedBox(height: 14),
            // Text.rich(
            //   TextSpan(
            //     style: theme.textTheme.bodySmall,
            //     children: [
            //       const TextSpan(text: '¿Primera vez en Elize? '),
            //       TextSpan(
            //         text: 'Active su cuenta',
            //         style: TextStyle(
            //           color: theme.colorScheme.primary,
            //           fontWeight: FontWeight.w700,
            //         ),
            //       ),
            //     ],
            //   ),
            //   textAlign: TextAlign.center,
            // ),
            const SizedBox(height: 8),
            Text(
              //'Soporte 0996491082 · info@elize.com.ec',
              'Soporte · info@elize.com.ec',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                color: theme.colorScheme.onSecondary,
              ),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CardFormWidget(),
            const SizedBox(height: 18),
            Row(
              children: [
                // Expanded(
                //   child: Divider(
                //     color: theme.colorScheme.outline,
                //     height: 1,
                //   ),
                // ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 14),
                //   child: Text(
                //     'O',
                //     style: theme.textTheme.labelSmall?.copyWith(
                //       color: theme.colorScheme.onSecondary,
                //       fontWeight: FontWeight.w600,
                //     ),
                //   ),
                // ),
                Expanded(
                  child: Divider(
                    color: theme.colorScheme.outline,
                    height: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Semantics(
            //   label:
            //       'Acceso biométrico, elemento visual para una futura función',
            //   child: Container(
            //     height: 50,
            //     decoration: BoxDecoration(
            //       color: theme.brightness == Brightness.dark
            //           ? const Color(0xFF221F17)
            //           : const Color(0xFFFDFCF4),
            //       borderRadius: BorderRadius.circular(14),
            //       border: Border.all(color: theme.colorScheme.outline),
            //     ),
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         Icon(Icons.fingerprint_rounded,
            //             size: 19, color: theme.colorScheme.primary),
            //         const SizedBox(width: 10),
            //         Text('Usar huella o Face ID',
            //             style: theme.textTheme.labelLarge),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      );
    }

    return ElizeLightPattern(
      panel: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ElizePalette.olive.withValues(alpha: .28),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.school_outlined,
                  color: theme.brightness == Brightness.dark
                      ? ElizePalette.cream
                      : ElizePalette.ink,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text('Acceso institucional',
                    style: theme.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Todo Elize,\nen un solo lugar.',
              style: theme.textTheme.headlineSmall?.copyWith(height: 1.12)),
          const SizedBox(height: 9),
          Text(
            'Conéctese con su comunidad educativa y consulte sus servicios de forma segura.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 22),
          MyButtonWidget(
            text: 'Ingresar a mi cuenta',
            height: 54,
            icon: const Icon(Icons.arrow_forward_rounded,
                color: ElizePalette.onOrange, size: 19),
            onPressed: () => setState(() => credentials = true),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: theme.colorScheme.onSurface,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: widget.controller.gotoResetPassword,
              icon: const Icon(Icons.lock_reset_rounded, size: 19),
              label: const Text('Restablecer acceso'),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border:
                  Border.all(color: ElizePalette.olive.withValues(alpha: .5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined,
                    size: 19, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Ingreso protegido con sus credenciales institucionales.',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
