import 'package:elize/app/data/models/representative/collecting_response_model.dart';
import 'package:elize/app/helpers/format_helper.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CardPayWidget extends StatelessWidget {
  CardPayWidget({super.key, required this.totalPay, required this.producto});
  final selected = false.obs;
  final RxMap<int, double> totalPay;
  final Producto producto;
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    controller.text = producto.estado == "PENDIENTE"
        ? producto.deudaReal.toString()
        : producto.deudaRestante.toString();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),

      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Get.height < 750 ? 17 : 20,
                vertical: Get.height < 750 ? 10 : 15),
            child: headInfo(),
          ),
          const Divider(
            height: 0.2,
            thickness: 0.2,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Get.height < 750 ? 17 : 20,
                vertical: Get.height < 750 ? 10 : 15),
            child: botPrice(context),
          )
        ],
      ),
    );
  }

  Row headInfo() {
    var finish = producto.fechaFin.isBefore(DateTime.now());
    var tiempo = FormatHelper.calculateTimeDistance(producto.fechaFin, DateTime.now());
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(producto.producto,
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                      fontWeight: FontWeight.w800,
                      color: Get.theme.colorScheme.primaryContainer)),
              const SizedBox(height: 3),
              Row(
                children: [
                  // 1 de abr al 31 de abr
                  producto.recurrente
                      ? Text("Recurrente",
                          style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 10
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                              color: Get.theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w600))
                      : Text(
                          "${DateFormat('dd MMM').format(producto.fechaInicio).toLowerCase()} al ${DateFormat('dd MMM').format(producto.fechaFin).toLowerCase()}",
                          style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 10
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                              color: Get.theme.colorScheme.onSurface,
                              fontWeight: FontWeight.normal)),
                  const SizedBox(width: 5),
                  if (producto.aplicaDescuento &&
                      producto.descuentoMostrarEtiqueta)
                    disscount("${producto.porcentajeDescuento}%"),
                ],
              ),
              const SizedBox(height: 3),
              if (!producto.recurrente && finish)
                // const Text("Con retraso desde hace 41 das",
                //     style: TextStyle(
                //         fontSize: 11,
                //         color: ColorsApp.red,
                //         fontWeight: FontWeight.w400)),
                Text(
                    // "Con retraso de  ${time["time"]} ${timeValues[time["type"]]}",
                    "Con retraso de ${tiempo["amount"]} ${FormatHelper.timeUnitLabels[tiempo["unit"]]!.substring(0, FormatHelper.timeUnitLabels[tiempo["unit"]]!.length - ((tiempo["amount"]) == 1 ? tiempo["unit"] == TimeUnit.months ? 2 : 1 : 0))}",
                    style: TextStyle(
                        fontSize: Get.height < 700
                            ? 7
                            : Get.height < 750
                                ? 9
                                : 11,
                        color: ColorsApp.red,
                        fontWeight: FontWeight.w400)),
            ],
          ),
        ),
        // check box
        Transform.scale(
          scale: Get.height < 700 ? 1.6 : 1.8,
          child: Obx(
            () => Checkbox(
              value: selected.value,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              fillColor: WidgetStateProperty.all(Get.theme.colorScheme.primary),
              // hoverColor: Get.theme.colorScheme.primary,

              onChanged: (value) {
                selected.value = value!;
                if (value) {
                  // totalPay.value += producto.precio;
                  controller.text = producto.estado == "PENDIENTE"
                      ? producto.deudaReal.toString()
                      : producto.deudaRestante.toString();
                  totalPay[producto.idproducto] = producto.estado == "PENDIENTE"
                      ? producto.deudaReal!.toDouble()
                      : producto.deudaRestante.toDouble();
                } else {
                  totalPay.remove(producto.idproducto);
                }
              },
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ),
      ],
    );
  }

// descuento
  Widget disscount(String discount) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.onInverseSurface,
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.grey. withValues(alpha: 0.5),
          //     spreadRadius: 1,
          //     blurRadius: 7,
          //     offset: const Offset(0, 3), // changes position of shadow
          //   ),
          // ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        child: Text(discount,
            style: TextStyle(
                fontSize: Get.height < 750 ? 8 : 10,
                color: const Color(0xff009EF7),
                fontWeight: FontWeight.w600)),
      );

  Row botPrice(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            "\$${producto.estado == "PENDIENTE" ? producto.deudaReal : producto.deudaRestante}",
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 18
                    : Get.height < 750
                        ? 21
                        : 24,
                fontWeight: FontWeight.w900,
                color: Get.theme.colorScheme.primaryContainer),
          ),
        ),
        //  text field to amount abone to price total
        Expanded(
          child: Container(
            // width: 100,
            height: Get.height < 700 ? 40 : 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Get.theme.colorScheme.onInverseSurface,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // icon dolar
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "\$",
                    style: TextStyle(
                        fontSize: Get.height < 700
                            ? 14
                            : Get.height < 700
                                ? 17
                                : 20,
                        fontWeight: FontWeight.normal,
                        color: Get.theme.colorScheme.primaryContainer),
                  ),
                ),
                // const VerticalDivider(
                //   width: 2,
                //   thickness: 2,
                // ),
                Expanded(
                  child: Obx(
                    () => TextField(
                      enabled: selected.value,
                      controller: controller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        // suffixIcon: IconButton(
                        //   onPressed: () => FocusScope.of(context).unfocus(),
                        //   icon: Icon(Icons.done),
                        // ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: Get.height < 700
                                ? 12
                                : Get.height < 750
                                    ? 14
                                    : 16),
                      ),
                      // que permita ingresar una cantidad menor o igual a 100.54 centavos
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^\d+[.,]?\d{0,2}')),
                        // que sea menor o igual a producto.deudareal
                      ],
                      onChanged: (value) {
                        if (value.isEmpty) {
                          totalPay.remove(producto.idproducto);
                          return;
                        }
                        // si es una coma cambiarlo por un punto
                        if (value.contains(",")) {
                          value = value.replaceAll(",", ".");
                          controller.text = value;
                          // focus al final
                          controller.selection = TextSelection.fromPosition(
                              TextPosition(offset: controller.text.length));
                        }
                        if (double.parse(value) > (producto.deudaReal ?? 0)) {
                          controller.text = producto.estado == "PENDIENTE"
                              ? producto.deudaReal.toString()
                              : producto.deudaRestante.toString();
                          // focus al final
                          controller.selection = TextSelection.fromPosition(
                              TextPosition(offset: controller.text.length));
                          totalPay[producto.idproducto] =
                              producto.estado == "PENDIENTE"
                                  ? producto.deudaReal?.toDouble() ?? 0
                                  : producto.deudaRestante.toDouble();
                          return;
                        }
                        totalPay[producto.idproducto] = double.parse(value);
                      },
                      onSubmitted: (value) {
                        if (value.isEmpty) {
                          selected.value = false;
                          return;
                        }
                      },

                      keyboardType:
                          // numeros con decimales, con punto ios
                          const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 17 : 20,
                          fontWeight: FontWeight.normal,
                          color: !selected.value
                              ? Get.theme.colorScheme.primaryContainer
                                  . withValues(alpha: 0.2)
                              : Get.theme.colorScheme.primaryContainer),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
