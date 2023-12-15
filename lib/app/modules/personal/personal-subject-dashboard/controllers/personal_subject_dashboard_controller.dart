import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/personal_subject_response_model.dart';
import 'package:elize/app/data/providers/personal/subject_provider.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:get/get.dart';

class PersonalSubjectDashboardController extends GetxController {
  var homaController = Get.find<HomePersonalController>();
  late final Clase subject;
  late final Parcial partialSelected;
  SubjectProvider sp;
  final isLoading = false.obs;

  ResumenMateria? resume;

  PersonalSubjectDashboardController({required this.sp});

  @override
  void onInit() async {
    subject = homaController.dataPartial!.clases!.firstWhere((element) => element.idClase == Get.arguments);
    partialSelected = homaController.partialSelected!;
    await getData();
    super.onInit();
  }

  Future<void> getData() async {
    try {
      isLoading.value = true;
      var response = await sp.getData(
          token: dashboardController.modules.token,
          idclase: subject.idClase!,
          idparcial: partialSelected.idParcial!,
          idcursoparalelo: subject.idCursoParalelo!);
      if (response.ok ?? false) {
        resume = response.datos;
      } else {
        showSnackBar(response.observacion ?? unexpectedError, type: TypeSnackBar.warning);
      }
    } catch (e) {
      // //print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
