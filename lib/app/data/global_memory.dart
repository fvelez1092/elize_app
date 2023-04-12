import 'package:elize/app/data/models/login_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:elize/app/data/models/user_model.dart';
import 'package:get_storage/get_storage.dart';

class GlobalMemory {
  User? user;

  String? userIdDevice;

  List<Institution>? instituciones;
  late int institutionSelected;

  // List<TiposAcceso>? tiposAccesos;
  late int tipoAccesoSelected;

  GetStorage box = GetStorage();

  static GlobalMemory get to => Get.find();

  Institution get institution => instituciones![institutionSelected];

  TiposAcceso get accessType => institution.tiposAccesos[tipoAccesoSelected];

  List<Representative> get representatives => accessType.representatives!;
  List<Representado> representatidesActivos = [];

  Future<void> logout() async {
    await box.erase();
    user = null;
    Get.offAllNamed(Routes.login);
  }

  bool haveUser() {
    if (box.hasData("user")) {
      user = User.fromJson(box.read("user"));
      return true;
    }
    return false;
  }

  Future<void> saveUser(User user) async {
    this.user = user;
    await box.write("user", user.toJson());
  }

  Future<void> saveInstitutions(LoginResponse loginResponse) async {
    instituciones = loginResponse.instituciones;
    await box.write("instituciones", loginResponse.institutionsToJson());
  }

  // have institutions
  bool haveInstitutions() {
    if (box.hasData("instituciones")) {
      instituciones =
          LoginResponse.institutionsFromJson(box.read("instituciones"));
      return true;
    }
    return false;
  }

  Future<void> saveIdRepresentative({required int idRepresentante}) async {
    await box.write("idRepresentante", idRepresentante);
  }

  int? haveIdRepresentative() {
    if (box.hasData("idRepresentante")) {
      return box.read("idRepresentante");
    }
    return null;
  }

  Future<void> saveModulesFromRepresentative(
      {required ModulesResponse modules, required int id}) async {
    await box.write("modules_$id", modules.toJson());
  }

  ModulesResponse haveModulesFromRepresentative(
      {required int idPerosnaEstudiante}) {
    return ModulesResponse.fromJson(box.read("modules_$idPerosnaEstudiante"));
  }
}
