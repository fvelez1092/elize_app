import 'dart:async';

import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class GlobalMemory {
  GetStorage box = GetStorage();

  late EdgeInsets padding;
  NotificationResponseModel? dataNotification;
  bool isLogout =
      false; // esta variable es para saber si se hizo logout o no (para que no se haga doble, tripe, etc, logout). Es para saber que ya me estoy deslogeando (bandera)

  String? userIdDevice;

  List<Institution>? institutions;
  late int institutionSelected;

  late int tipoAccesoSelected;

  Institution get institution => institutions![institutionSelected];

  TiposAcceso get accessType => institution.tiposAccesos[tipoAccesoSelected];

  // late bool isRepresentative;
  List<Representative>? get representatives => accessType.representatives;
  // Representative get representative => representatives[representativeSelected];
  // late int representativeSelected;
  static GlobalMemory get to => Get.find();

  String apiUrl = "";

  // estudiante
  List<Period>? get periodsStudent => accessType.periodosEstudiante;
  Period get periodStudentSelected => periodsStudent![periodSelectedIndex];
  late int periodStudentSelectedIndex;

  // estos solo se van a poder acceder si es personal
  List<Period> get periods => accessType.datosPersonal!;
  Period get periodSelected => periods[periodSelectedIndex];
  Rol get rol => periodSelected.roles[rolSelectedIndex];
  late int periodSelectedIndex;

  late int rolSelectedIndex;

  late bool isPersonal;
  late bool isStudent;

  void cleanMemory() {
    isPersonal = false;
    isStudent = false;
    institutions = null;
    institutionSelected = 0;
    tipoAccesoSelected = 0;
    periodSelectedIndex = 0;
    rolSelectedIndex = 0;
  }

  Future<void> logout() async {
    await box.erase();
    await OneSignal.logout();
    GlobalMemory.to.isLogout = false;
    cleanMemory();
    Get.offAllNamed(Routes.login);
  }

  Future<void> saveInstitutions(List<Institution> instituciones) async {
    // institutions = loginResponse.instituciones;
    institutions = instituciones;
    await box.write("instituciones", institutionsToJson(instituciones));
  }

  void updateRestablecer() async {
    // institution.recuperacion = false;
    await box.write("instituciones", institutionsToJson(institutions!));
  }

  // save institution selected
  Future<void> saveInstitutionSelected(int index) async {
    institutionSelected = index;
    await box.write("institutionSelected", index);
  }

  // get institution selected
  int? haveInstitutionSelected() {
    if (box.hasData("institutionSelected")) {
      institutionSelected = box.read("institutionSelected");
      return institutionSelected;
    }
    return null;
  }

  // SAVE ACCESS TYPE SELECTED
  // se guarda el index del tipo de acceso seleccionado
  Future<void> saveAccessTypeSelected(int index) async {
    tipoAccesoSelected = index;
    isPersonal = accessType.datosPersonal != null;
    isStudent = accessType.periodosEstudiante != null;
    await box.write("tipoAccesoSelected", index);
  }

  // GET TIPO period SELECTED
  int? haveAccessTypeSelected() {
    if (box.hasData("tipoAccesoSelected")) {
      tipoAccesoSelected = box.read("tipoAccesoSelected");
      isPersonal = accessType.datosPersonal != null;
      isStudent = accessType.periodosEstudiante != null;
      return tipoAccesoSelected;
    }
    return null;
  }

  Future<void> savePeriodSelected(int index) async {
    periodSelectedIndex = index;
    await box.write("periodSelected", index);
  }

  // GET TIPO period SELECTED
  int? havePeriodSelected() {
    if (box.hasData("periodSelected")) {
      periodSelectedIndex = box.read("periodSelected");
      return periodSelectedIndex;
    }
    return null;
  }

  // save periodStudentSelected
  Future<void> savePeriodStudentSelected(int index) async {
    periodStudentSelectedIndex = index;
    await box.write("periodStudentSelected", index);
  }

  // get periodStudentSelected
  int? havePeriodStudentSelected() {
    if (box.hasData("periodStudentSelected")) {
      periodStudentSelectedIndex = box.read("periodStudentSelected");
      return periodStudentSelectedIndex;
    }
    return null;
  }

  // se guarda index del rol seleccionado
  Future<void> saveRolSelected({required int index}) async {
    rolSelectedIndex = index;
    await box.write("rolSelected", index);
  }

  // remove rol selected

  void removeRolSelected() {
    box.remove("rolSelected");
    box.remove('partialCurse');
    box.remove('periodSelected');
  }

  int? haveRol() {
    if (box.hasData("rolSelected")) {
      rolSelectedIndex = box.read("rolSelected");
      return rolSelectedIndex;
    }
    return null;
  }

  // have institutions
  bool haveInstitutions() {
    if (box.hasData("instituciones")) {
      institutions = LoginResponse.institutionsFromJson(box.read("instituciones"));
      return true;
    }
    return false;
  }

  // se guarda el id des representante mas no el index
  Future<void> saveIdRepresentative({required int idRepresentante}) async {
    await box.write("idRepresentante", idRepresentante);
  }

  int? haveIdRepresentative() {
    if (box.hasData("idRepresentante")) {
      return box.read("idRepresentante");
    }
    return null;
  }

  Future<void> updateRepresentatives(List<Representado> representatives) async {}

  // Future<void> saveModulesFromRepresentative({required ModulesResponse modules, required int id}) async {
  //   await box.write("modules_$id", modules.toJson());
  // }

  // ModulesResponse haveModulesFromRepresentative(
  //     {required int idPerosnaEstudiante}) {
  //   return ModulesResponse.fromJson(box.read("modules_$idPerosnaEstudiante"));
  // }
}
