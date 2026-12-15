import 'logo_widget.dart';
import 'theme_toggle_button.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBarWidget extends StatelessWidget {
  const MyAppBarWidget({
    super.key,
    this.text,
    this.onPressedBack,
    this.showChangeRepresentative = false,
    this.actions,
    this.partials,
    this.withPadding = true,
    this.color,
    this.showBanner = true,
    this.showMenuButton = true,
    this.showModuleTitle = true,
  });
  final String? text;
  final VoidCallback? onPressedBack;
  final bool showChangeRepresentative;
  final List<Widget>? actions;
  final List<Parcial>? partials;
  final bool withPadding;
  final Color? color;
  final bool showBanner;
  final bool showMenuButton;
  final bool showModuleTitle;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var height = MediaQuery.of(context).size.height;
    final appBar = Container(
      padding: withPadding ? GlobalMemory.to.padding : null,
      height: height * 0.077,
      alignment: Alignment.center,
      decoration: color == null ? null : BoxDecoration(color: color),
      child: Row(
        children: <Widget>[
          if (showMenuButton)
            ItemSplashWidget(
              decoration: BoxDecoration(
                color: color == null
                    ? context.elize.glass
                    : Get.theme.colorScheme.onInverseSurface,
                borderRadius: BorderRadius.circular(50),
              ),
              onTap: onPressedBack ??
                  () {
                    // open the drawer
                    Get.focusScope?.unfocus();
                    Scaffold.of(context).openDrawer();
                  },
              child: SizedBox(
                // padding: const EdgeInsets.all(7),
                width: Get.height < 750 ? 35 : 42,
                height: Get.height < 750 ? 35 : 42,

                child: Icon(
                  onPressedBack != null ? Icons.arrow_back : Icons.menu,
                  size: Get.height < 750 ? 18 : 22,
                ),
              ),
            ),
          if (showMenuButton) const SizedBox(width: 10),
          // image fron network,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (text == null) const LogoWidget(width: 76, height: 16),
                if (text == null && showModuleTitle) const SizedBox(height: 2),
                Flexible(
                    child: text != null
                        ? Text(
                            text!,
                            style: TextStyle(
                              color: Get.theme.colorScheme.onPrimary,
                              fontSize: height < 700
                                  ? 15
                                  : height < 750
                                      ? 17
                                      : 20,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : text == null &&
                                showModuleTitle &&
                                Get.isRegistered<DashboardController>()
                            ? Obx(
                                () => Text(
                                  dashboardController
                                      .modulesMain[dashboardController
                                          .selectedIndex.value]
                                      .modulo,
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.onPrimary,
                                    fontSize: height < 750
                                        ? 15
                                        : height < 800
                                            ? 17
                                            : 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 2,
                                ),
                              )
                            : const SizedBox.shrink()),
              ],
            ),
          ),

          if (partials != null)
            ItemSplashWidget(
              decoration: BoxDecoration(
                color: context.elize.glass,
                borderRadius: BorderRadius.circular(50),
              ),
              onTap: () {
                modalBottomPartials(
                  context,
                  partials: partials!,
                );
              },
              child: SizedBox(
                // padding: const EdgeInsets.all(7),
                width: Get.height < 750 ? 35 : 42,
                height: Get.height < 750 ? 35 : 42,

                child: Icon(
                  Icons.view_kanban_outlined,
                  size: Get.height < 750 ? 18 : 22,
                ),
              ),
            ),
          if (partials != null)
            const SizedBox(
              width: 10,
            ),
          if (showChangeRepresentative)
            ItemSplashWidget(
              decoration: BoxDecoration(
                color: context.elize.glass,
                borderRadius: BorderRadius.circular(50),
              ),
              onTap: () {
                modalBottomRepresentatives(context,
                    representatives: dashboardController.modules.representados,
                    periodos: GlobalMemory.to.accessType.datosPersonal);
              },
              child: SizedBox(
                // padding: const EdgeInsets.all(7),
                width: Get.height < 750 ? 35 : 42,
                height: Get.height < 750 ? 35 : 42,

                child: Icon(
                  GlobalMemory.to.isPersonal
                      ? Icons.dashboard_outlined
                      : Icons.people,
                  size: Get.height < 750 ? 18 : 22,
                ),
              ),
            ),
          const ThemeToggleButton(),
          if (actions != null)
            Row(
              children: actions!,
            ),
        ],
      ),
    );
    return appBar;
  }
}
