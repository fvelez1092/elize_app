// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

// class RefreshWidget extends StatelessWidget {
//   const RefreshWidget(
//       {super.key,
//       required this.controller,
//       required this.child,
//       required this.onRefresh,
//       this.onLoading});
//   final RefreshController controller;
//   final Function onRefresh;
//   final Function? onLoading;
//   final Widget child;

//   @override
//   Widget build(BuildContext context) {
//     return SmartRefresher(
//       physics: const BouncingScrollPhysics(),
//       controller: controller,
//       enablePullDown: true,
//       enablePullUp: onLoading!=null,
//       header: WaterDropHeader(
//         complete: const Icon(Icons.check, color: Colors.green),
//         waterDropColor: Get.theme.colorScheme.primary,
//       ),
//       footer: const ClassicFooter(
//         loadStyle: LoadStyle.ShowWhenLoading,
//         noDataText: "No hay más datos",
//         loadingText: "Cargando",
//         idleIcon: Icon(Icons.arrow_upward),
//         idleText: "Desliza para cargar más",
//         failedText: "Error al cargar",
//         failedIcon: Icon(Icons.error),
//         canLoadingIcon: Icon(Icons.arrow_downward),
//         canLoadingText: "Suelta para cargar más",
//         noMoreIcon: Icon(Icons.arrow_upward),
//         spacing: 20,
//         height: 60,
//         completeDuration: Duration(milliseconds: 800),
//       ),
//       onRefresh: onRefresh as void Function(),
//       onLoading: onLoading as void Function()?,
//       child: child,
//     );
//   }
// }
