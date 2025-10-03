import 'package:elize/app/data/models/representative/pasarela/type_payment.dart';
import 'package:flutter/material.dart';

/// Variable global que almacena el tipo de pago seleccionado
/// 
/// Valores:
/// - 0: Corriente
/// - 2: Diferido con interes
/// - 3: Diferido sin interes
int tpayment = 0;

/// Widget de grupo de radio buttons para tipos de pago
///
/// Permite seleccionar entre diferentes tipos de pago:
/// - Corriente (default)
/// - Diferido con interes
/// - Diferido sin interes
///
/// El valor seleccionado se almacena en la variable global [tpayment]
class RadioGroup extends StatefulWidget {
  const RadioGroup({super.key});

  @override
  State<RadioGroup> createState() => _RadioGroupState();
}

class _RadioGroupState extends State<RadioGroup> {
  /// Nombre del tipo de pago seleccionado
  String radioItem = 'Corriente';

  /// ID del tipo de pago seleccionado
  int id = 1;

  /// Lista de tipos de pago disponibles
  final List<TypePayment> pList = [
    TypePayment(
      index: 0,
      name: 'Corriente',
    ),
    TypePayment(
      index: 2,
      name: 'Diferido con interes',
    ),
    TypePayment(
      index: 3,
      name: 'Diferido sin interes',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: pList
          .map(
            (data) => RadioListTile(
              title: Text(data.name),
              groupValue: id,
              activeColor: Colors.green,
              value: data.index,
              onChanged: (val) {
                setState(() {
                  radioItem = data.name;
                  id = data.index;
                  tpayment = data.index;
                });
              },
            ),
          )
          .toList(),
    );
  }
}
