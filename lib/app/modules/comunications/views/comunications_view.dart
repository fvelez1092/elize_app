import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/comunications-detail/bindings/comunication_detail_binding.dart';
import 'package:elize_app/app/modules/comunications-detail/views/comunication_detail_view.dart';
import 'package:elize_app/app/modules/comunications/bindings/comunications_binding.dart';
import 'package:elize_app/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/modules/widgets/home_navigator_main.dart';
import '../controllers/comunications_controller.dart';

class ComunicationsView extends GetView<ComunicationsController> {
  const ComunicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeNavigatorMain(
        onGenerateRoute: (RouteSettings settings) {
          GetPage builder;
          switch (settings.name) {
            case '/':
              builder = GetPage(
                name: Routes.comunications,
                page: () => page(),
                binding: ComunicationsBinding(),
              );
              break;
            case Routes.comunicationDetail:
              builder = GetPage(
                name: Routes.comunicationDetail,
                page: () => const ComunicationDetailView(),
                arguments: settings.arguments,
                binding: ComunicationDetailBinding(),
              );
              break;

            default:
              throw Exception('Invalid route: ${settings.name}');
          }
          return GetPageRoute(
            settings: settings,
            page: () => builder.page(),
            binding: builder.binding,
            // transition: Transition.zoom,
            transitionDuration: const Duration(milliseconds: 100),
          );
        },
        navigatorKey: controller.navigatorKey);
  }

  Widget page() => BodyWidget(
        children: [
          const SizedBox(
            height: 10,
          ),
          Text(GlobalMemory.to.institution.institucion,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.end),
          const SizedBox(
            height: 10,
          ),
          ComunicationsWidget(
            title: "Comunicaciones",
          )
        ],
      );
}
