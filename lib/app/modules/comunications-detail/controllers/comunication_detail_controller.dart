import 'dart:isolate';
import 'dart:ui';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  List files = [];
  late ComunicationProvider cp;
  final isLoading = true.obs;
  late final ReceivePort _port;
  @override
  void onInit() async {
    cp = Get.find();

    comunication = Get.arguments;
    _port = ReceivePort();

    IsolateNameServer.registerPortWithName(
        _port.sendPort, 'downloader_send_port');
    _port.listen(
      (dynamic data) {
        // String id = data[0];
        DownloadTaskStatus status = data[1];
        // progressDownloader.value = data[2];

        if (status == DownloadTaskStatus.complete) {
        } else if (status == DownloadTaskStatus.failed) {}
      },
    );
    FlutterDownloader.registerCallback(downloadCallback);
    await getDetail();
    super.onInit();
  }

  Future<void> getDetail() async {
    // await GlobalMemory.to.removeNotification();
    try {
      var detail = await cp.getDetalle(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id);

      comunication.emisor = detail.datos[0].emisor;
      comunication.detalle = detail.datos[0].detalle;
      files = detail.datos[0].archivos;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      if (kDebugMode) {
        print(e);
      }
      showSnackBar( dontEthernet, type: TypeSnackBar.warning);
    }
  }

  @override
  void onClose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    _port.close();
    super.onClose();
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
      String id, DownloadTaskStatus status, int progress) {
    final SendPort? send =
        IsolateNameServer.lookupPortByName('downloader_send_port');
    if (status == DownloadTaskStatus.complete) {
    } else if (status == DownloadTaskStatus.failed) {
      // print('Download failed');
    }
    send!.send([id, status, progress]);
  }
}
