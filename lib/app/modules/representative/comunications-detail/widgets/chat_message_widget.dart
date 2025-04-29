import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatMessage extends StatelessWidget {
  // final String uid;
  final String text;
  final String nombre;
  final int idMessage;
  final bool isMyMessage;
  final RxList<Respuesta>? subrespuestas;
  final AnimationController animationController;
  final RxInt? idSelected;
  final FocusNode? fn;

  ChatMessage({
    Key? key,
    required this.text,
    required this.animationController,
    required this.isMyMessage,
    required this.nombre,
    required this.idMessage,
    this.idSelected,
    this.subrespuestas,
    required this.fn,
  }) : super(key: key);

  final offset = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    // final authService= Provider.of<AuthService>(context, listen: false);
    return FadeTransition(
      opacity: animationController,
      child: SizeTransition(
        sizeFactor:
            CurvedAnimation(parent: animationController, curve: Curves.easeOut),
        child: isMyMessage
            ? _myMessage()
            : GlobalMemory.to.isPersonal
                ? _notMyMessagePersonal()
                : _notMyMessage(),
      ),
    );
  }

  Widget _myMessage() {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(
          right: 5,
          bottom: 5,
          left: 50,
        ),
        decoration: const BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              nombre,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            ),
            Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }

  Widget respondable(Widget child) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        offset.value += details.primaryDelta!;
        if (offset.value > MediaQuery.of(Get.context!).size.width / 5) {
          offset.value = MediaQuery.of(Get.context!).size.width / 5;
        }
        if (offset.value < 0) {
          offset.value = 0;
        }
      },
      onHorizontalDragEnd: (details) {
        if (offset.value == MediaQuery.of(Get.context!).size.width / 5) {
          // ScaffoldMessenger.of(Get.context!).showSnackBar(
          //   SnackBar(content: Text('Respondido: ${text}')),
          // );
          idSelected!.value = idMessage;
          fn?.requestFocus();
        }
        offset.value = 0.0; // Reinicia el desplazamiento
      },
      child: Obx(
        () => Transform.translate(
          offset: Offset(offset.value, 0),
          child: child,
        ),
      ),
    );
  }

  Widget wrapObx({required Widget child}) {
    if (GlobalMemory.to.isPersonal) {
      return Obx(() => child);
    } else {
      return child;
    }
  }

  Widget _notMyMessage() {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(
        right: 50,
        bottom: 5,
        left: 5,
      ),
      decoration: BoxDecoration(
          color: Colors.green.shade100,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          border: idSelected?.value == idMessage
              ? Border.all(width: 4, color: Colors.black)
              : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nombre,
            style: const TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.start,
          ),
          Text(
            text,
            style: const TextStyle(color: Colors.black, fontSize: 18),
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }

  Widget _notMyMessagePersonal() {
    var child = Align(
      alignment: Alignment.centerLeft,
      child:
          // Obx(
          // () =>
          Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => _notMyMessage()),
          Obx(() => subrespuestas != null && subrespuestas!.isNotEmpty
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: subrespuestas!.map((e) {
                    return Container(
                      // alignment: Alignment.centerLeft,
                      // width: double.minPositive,
                      padding: const EdgeInsets.all(8),
                      margin: const EdgeInsets.only(
                        right: 50,
                        bottom: 5,
                        left: 50,
                      ),
                      decoration: const BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          )),
                      child: Text(
                        e.comentario ?? "",
                        style:
                            const TextStyle(color: Colors.white, fontSize: 18),
                        textAlign: TextAlign.start,
                      ),
                    );
                  }).toList())
              : SizedBox.shrink())
        ],
      ),

      // ),
    );

    return respondable(child);
  }
}
