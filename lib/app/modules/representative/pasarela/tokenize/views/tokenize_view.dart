import 'dart:collection';
import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/pasarela/customer.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_cardrsp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:get/get.dart';

import '../controllers/tokenize_controller.dart';

/// Vista de tarjetas tokenizadas guardadas
///
/// Muestra las tarjetas de credito previamente guardadas
/// del usuario con las siguientes funcionalidades:
/// - Listado visual de tarjetas con CreditCardWidget
/// - Seleccion de tarjeta para pago
/// - Eliminacion de tarjetas guardadas
/// - Procesamiento de pago con tarjeta seleccionada
///
/// Las tarjetas se cargan desde GetStorage (boxTarjetas)
/// y se muestran con datos enmascarados por seguridad.
class TokenizeView extends GetView<TokenizeController> {
  const TokenizeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tarjetas seleccionadas"),
      ),
      body: SafeArea(
        child: Obx(
          () => controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : controller.cards.isEmpty
                  ? const Center(
                      child: Text("No hay Datos"),
                    )
                  : Container(
                      padding: const EdgeInsets.all(20),
                      child: ListView.builder(
                        itemCount: controller.cards.length,
                        itemBuilder: (BuildContext context, int index) {
                          var card = controller.cards[index];
                          return InkWell(
                            onTap: () {
                              payViaExistingCard(context, card);
                            },
                            child: CreditCardWidget(
                              // cardNumber: card['cardNumber'],
                              cardNumber: '4200000000000000',
                              expiryDate: card['expiryDate'],
                              cardHolderName: card['cardHolderName'],
                              cvvCode: card['cvvCode'],
                              showBackView: false,
                              onCreditCardWidgetChange: (CreditCardBrand) {},
                            ),
                          );
                        },
                      ),
                    ),
        ),
      ),
    );
  }

  payViaExistingCard(BuildContext context, card) async {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: SingleChildScrollView(
              child: Stack(
                children: <Widget>[
                  Positioned(
                    right: -40.0,
                    top: -40.0,
                    child: InkResponse(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Icon(Icons.close),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      children: <Widget>[
                        const Text("Escoja una opcion para continuar.."),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: MaterialButton(
                            color: Colors.red,
                            child: const Column(
                              children: <Widget>[
                                Padding(padding: EdgeInsets.all(2)),
                                Icon(Icons.delete, color: Colors.white),
                                Text(
                                  "Eliminar",
                                  style: TextStyle(color: Colors.white),
                                ),
                                Padding(padding: EdgeInsets.all(2))
                              ],
                            ),
                            onPressed: () {
                              //Elimina data
                              controller.deleteCard(card["resultId"]);
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: MaterialButton(
                            color: Colors.blueAccent,
                            child: const Column(
                              children: <Widget>[
                                Padding(padding: EdgeInsets.all(2)),
                                Icon(Icons.payment, color: Colors.white),
                                Text(
                                  "Pagar",
                                  style: TextStyle(color: Colors.white),
                                ),
                                Padding(padding: EdgeInsets.all(2))
                              ],
                            ),
                            onPressed: () async {
                              DWTokenCardRsp tokenRsp;
                              Map<String, dynamic> tokenCard = HashMap<String, dynamic>();
                              String cardID = card["resultId"];
                              if (cardID.isNotEmpty) {
                                tokenRsp = DWTokenCardRsp(
                                    codRsp: "OK", msjRsp: "Token Obtenido correctamente", resultId: card["resultId"]);
                                tokenCard["CodRsp"] = "OK";
                                tokenCard["MsjRsp"] = "Pago con tarjeta";
                                tokenCard["ResultId"] = card["resultId"];
                                // SharedPref.prefs = await SharedPreferences.getInstance();
                                // final customerTemp = SharedPref.getPrefString(key: "customerInfo");  esto hacerlo con GlobalMemory.to.box
                                var customerTemp = GlobalMemory.to.box.read("customerInfo");
                                final customer = Customer.fromJson(json.decode(customerTemp));
                                controller.openPaymentGatewayToken(customer, 0, 1, 0.15, 1.15, 1, tokenRsp);
                              } else {
                                tokenRsp = DWTokenCardRsp(
                                    codRsp: "ERR", msjRsp: "Error al obtener el token", resultId: card["resultId"]);
                                tokenCard["CodRsp"] = "ERR";
                                tokenCard["MsjRsp"] = "Error al obtener el token";
                                tokenCard["ResultId"] = card["resultId"];
                              }
                              Navigator.of(context).pop(tokenRsp.getParams());
                            },
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
