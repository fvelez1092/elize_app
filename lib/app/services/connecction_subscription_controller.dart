import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

enum ConnecctionStatus { offline, online }

class ConnectionSubscriptionController extends GetxController {
  late StreamSubscription _connectionSubscription;

  static ConnectionSubscriptionController get to => Get.find();

  final status = Rx<ConnecctionStatus>(ConnecctionStatus.online);

  @override
  void onInit() async {
    super.onInit();
    // status.value = await Connectivity().checkConnectivity() == ConnectivityResult.none
    //     ? ConnecctionStatus.offline
    //     : ConnecctionStatus.online;
    // _connectionSubscription = Connectivity()
    //     .onConnectivityChanged
    //     .listen((ConnectivityResult result) {
    //   if (result == ConnectivityResult.none) {
    //     status.value = ConnecctionStatus.offline;
    //   } else {
    //     status.value = ConnecctionStatus.online;
    //   }
    // });

    _connectionSubscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      // Received changes in available connectivity types!
      status.value = result.contains(ConnectivityResult.none)
          ? ConnecctionStatus.offline
          : ConnecctionStatus.online;
    });
  }

  @override
  void onClose() {
    _connectionSubscription.cancel();
    super.onClose();
  }
}
