// import 'dart:isolate';
// import 'dart:ui';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/helpers/format_helper.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';

class ClassActivityDetailController extends GetxController {
  late Activitie activitie;

  // late final ReceivePort _port;
  late Map<String, dynamic> tiempo;

  @override
  void onInit() {
    activitie = Get.arguments;
    tiempo = FormatHelper.calculateTimeDistance(
        activitie.detalleEntrega.habilitarPlazoExtendido
            ? activitie.detalleEntrega.fechaDeberExtendido!
            : activitie.detalleEntrega.fechaEntrega,
        activitie.detalleEntrega.fechaActual);
    // _port = ReceivePort();

    // IsolateNameServer.registerPortWithName(
    //     _port.sendPort, 'downloader_send_port2');
    // _port.listen(
    //   (dynamic data) {
    //     // String id = data[0];
    //     DownloadTaskStatus status = data[1];
    //     // progressDownloader.value = data[2];

    //     if (status == DownloadTaskStatus.complete) {
    //     } else if (status == DownloadTaskStatus.failed) {}
    //   },
    // );
    // FlutterDownloader.registerCallback(downloadCallback);
    super.onInit();
  }

  @override
  void onClose() {
    // IsolateNameServer.removePortNameMapping('downloader_send_port2');
    // _port.close();
    super.onClose();
  }

  // @pragma('vm:entry-point')
  // static void downloadCallback(
  //     String id, int status, int progress) {
  //   final SendPort? send =
  //       IsolateNameServer.lookupPortByName('downloader_send_port2');
  //   if (status == DownloadTaskStatus.complete) {
  //   } else if (status == DownloadTaskStatus.failed) {
  //     // print('Download failed');
  //   }
  //   send!.send([id, status, progress]);
  // }
}
