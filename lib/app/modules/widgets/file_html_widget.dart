import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
// import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class FileHtmlWidget extends StatelessWidget {
  const FileHtmlWidget(
      {super.key,
      required this.urlFile,
      required this.name,
      this.margin = const EdgeInsets.all(0),
      this.isDark = true});
  final String urlFile;
  final String name;
  final bool isDark;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 10,
      // height: 10,
      margin: margin,
      padding: EdgeInsets.symmetric(
          horizontal: GlobalMemory.to.height < 750 ? 12 : 15, vertical: GlobalMemory.to.height < 750 ? 8 : 10),
      decoration: BoxDecoration(
          color: isDark ? Get.theme.colorScheme.onBackground : Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(borderRadius)),
      child: HtmlWidget(
          // desgargar un archivo

          '''<a style="color: #009EF7;
        text-decoration: none;" 
        href="${Uri.encodeFull("$filesUrl/$urlFile")}" target="_blank
        }">$name</a>''',
          textStyle: TextStyle(
            fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
            fontWeight: FontWeight.w600,
          )),
    );
  }
}
