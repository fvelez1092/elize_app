import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/personal_subject_response_model.dart';
import 'package:elize/app/data/providers/personal/subject_provider.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:get/get.dart';

class PersonalSubjectDashboardController extends GetxController {
  var classroomController = Get.find<PersonalClassRoomController>();
  late final Clase subject;
  late CursoParalelo cursoParalelo;
  late final Parcial partialSelected;
  SubjectProvider sp;
  final isLoading = false.obs;

  ResumenMateria? resume;

  PersonalSubjectDashboardController({required this.sp});

  @override
  void onInit() async {
    subject = Get.arguments;
    cursoParalelo = classroomController.dataPartial!.cursosParalelos!
        .firstWhere(
            (element) => element.idCursoParalelo == subject.idCursoParalelo);
    partialSelected = classroomController.partialSelected!;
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
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? unexpectedError,
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      // //print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getData home-subject-dashboard personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }
}
