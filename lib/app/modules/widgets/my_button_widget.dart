import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget(
      {super.key, required this.onPressed, required this.text, this.isLoading});

  final Function onPressed;
  final String text;
  final RxBool? isLoading;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return SizedBox(
      width: width,
      height: height * 0.06,
      child: ElevatedButton(
        // style: ElevatedButton.styleFrom(
        //   primary: Get.theme.colorScheme.primary,
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(10),
        //   ),
        // ),
        onPressed: onPressed as void Function()?,

        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(
            Get.theme.colorScheme.primary,
          ),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        child: isLoading!=null
            ? Obx(
                () => isLoading!.value
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : Text(
                        text,
                        style: TextStyle(
                            color: Get.theme.colorScheme.surface,
                            fontSize: 16,
                            fontFamily:
                                Get.theme.textTheme.bodyLarge!.fontFamily,
                            fontWeight: FontWeight.bold),
                      ),
              )
            : Text(
                text,
                style: TextStyle(
                    color: Get.theme.colorScheme.surface,
                    fontSize: 16,
                    fontFamily: Get.theme.textTheme.bodyLarge!.fontFamily,
                    fontWeight: FontWeight.bold),
              ),
      ),
    );
  }
}
