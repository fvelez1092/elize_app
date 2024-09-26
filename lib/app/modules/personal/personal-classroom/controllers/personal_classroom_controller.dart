import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:get/get.dart';

class PersonalClassRoomController extends GetxController {
  final isLoading = false.obs;
  Parcial? partialSelected;
  final partialSelectedText = "".obs;
  PartialCurse? dataPartial;
  final cursosParalelosView = <CursoParalelo>[].obs;
  final homecontroller = Get.find<HomePersonalController>();

  // void changePartial(Parcial? parcial) {
  //   partialSelected = parcial;
  //   partialSelectedText.value = parcial!.nombre ?? "";
  //   homecontroller.partialSelectedOther = parcial;

  //   // getDataResume();
  // }

  Future<void> getData() async {
    // el el partialSelected selected del home es diferente al periodo selected de este
    if (homecontroller.partialSelectedOther != partialSelected) {
      partialSelected = homecontroller.partialSelectedOther;
      partialSelectedText.value = "${partialSelected?.modalidadDetalle} - ${partialSelected?.nombre ?? ''}";
      // await getDataResume();
      homecontroller.getPartialCurse(idParcial: partialSelected?.idParcial);
    }
    // await 2.delay();
    // print("getData");
  }
}
