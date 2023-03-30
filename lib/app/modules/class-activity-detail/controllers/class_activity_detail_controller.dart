import 'dart:isolate';
import 'dart:ui';

import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';

class ClassActivityDetailController extends GetxController {
  late Activitie activitie;

  late final ReceivePort _port;

  @override
  void onInit() {
    activitie = Get.arguments;
    _port = ReceivePort();

    IsolateNameServer.registerPortWithName(
        _port.sendPort, 'downloader_send_port');
    FlutterDownloader.registerCallback(downloadCallback);
    // _port.listen(
    //   (dynamic data) {
    //     String id = data[0];
    //     DownloadTaskStatus status = data[1];
    //     // progressDownloader.value = data[2];

    //     if (status == DownloadTaskStatus.complete) {
    //     } else if (status == DownloadTaskStatus.failed) {}
    //   },
    // );
    super.onInit();
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
      String id, DownloadTaskStatus status, int progress) {
    final SendPort? send =
        IsolateNameServer.lookupPortByName('downloader_send_port');
    if (status == DownloadTaskStatus.complete) {
    } else if (status == DownloadTaskStatus.failed) {
      print('Download failed');
    }
    send?.send([id, status, progress]);
  }
}
