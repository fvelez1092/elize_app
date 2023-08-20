import 'dart:async';

import 'package:elize/app/data/models/login_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// enum ScreenSize { small, medium, large }
class GlobalMemory {
  // final streamController = StreamController<bool>.broadcast();
  // Stream get stream => streamController.stream;
  late double height;
  late double width;

  late EdgeInsets padding;
  NotificationResponseModel? dataNotification;
  bool isLogout = false;

  String? userIdDevice;

  List<Institution>? institutions;
  late int institutionSelected;

  // List<TiposAcceso>? tiposAccesos;
  late int tipoAccesoSelected;

  GetStorage box = GetStorage();

  static GlobalMemory get to => Get.find();

  Institution get institution => institutions![institutionSelected];

  TiposAcceso get accessType => institution.tiposAccesos[tipoAccesoSelected];

  List<Representative> get representatives => accessType.representatives!;
  Representative get representative => representatives[representativeSelected];
  late int representativeSelected;

  List<Representado> representatidesActivos = [];

  // save notification
  // Future<void> saveNotification(NotificationResponseModel notification) async {
  //   dataNotification = notification;
  //   var json = notification.toJson();
  //   await box.write("notification", json);
  // }

  Future<void> logout() async {
    await box.erase();
    GlobalMemory.to.isLogout = false;
    institutions = null;
    Get.offAllNamed(Routes.login);
  }

  Future<void> saveInstitutions(LoginResponse loginResponse) async {
    institutions = loginResponse.instituciones;
    await box.write("instituciones", loginResponse.institutionsToJson());
  }

  void updateRestablecer() async {
    institution.recuperacion = false;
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
    await box.write("tipoAccesoSelected", index);
  }

  // GET TIPO ACCESO SELECTED
  int? haveAccessTypeSelected() {
    if (box.hasData("tipoAccesoSelected")) {
      tipoAccesoSelected = box.read("tipoAccesoSelected");
      return tipoAccesoSelected;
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

  Future<void> saveModulesFromRepresentative({required ModulesResponse modules, required int id}) async {
    await box.write("modules_$id", modules.toJson());
  }

  Future<void> updateRepresentatives(List<Representado> representatives) async {}

  // ModulesResponse haveModulesFromRepresentative(
  //     {required int idPerosnaEstudiante}) {
  //   return ModulesResponse.fromJson(box.read("modules_$idPerosnaEstudiante"));
  // }
}
