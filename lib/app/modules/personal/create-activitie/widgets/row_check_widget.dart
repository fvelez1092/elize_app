// import 'package:elize/app/themes/dark_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class RowCheckWidget extends StatelessWidget {
//   const RowCheckWidget({
//     super.key,
//     required this.child,
//     required this.value,
//     this.tooltipText,
//   });

//   final Widget child;
//   final RxBool value;
//   final String? tooltipText;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Obx(
//           () => Checkbox(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(4),
//             ),
//             // color del recuadro sin check
//             side: const BorderSide(
//               color: ColorsApp.black,
//               width: 1,
//             ),
//             fillColor: MaterialStateProperty.all(Get.theme.colorScheme.onPrimaryContainer),
//             value: value.value,
//             onChanged: (value) {
//               this.value.value = value!;
//             },
//           ),
//         ),
//         // const SizedBox(width: 10),
//         Expanded(child: child),
//         if (tooltipText != null)
//         SizedBox(
//           width: Get.height < 750 ? 10 : 12,
//         ),
//         // tooltip on click show message
//         if (tooltipText != null)
//         Tooltip(
//           message: tooltipText,
//           preferBelow: false,
//           child: const Icon(
//             Icons.info_outline,
//           ),
//         ),
//       ],
//     );
//   }
// }
