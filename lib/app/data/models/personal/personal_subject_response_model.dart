// To parse this JSON data, do
//
//     final personalCalssroomResponseModel = personalCalssroomResponseModelFromJson(jsonString);

import 'dart:convert';

PersonalSubjectResponseModel personalCalssroomResponseModelFromJson(String str) =>
    PersonalSubjectResponseModel.fromJson(json.decode(str));

// String personalCalssroomResponseModelToJson(PersonalCalssroomResponseModel data) => json.encode(data.toJson());

class PersonalSubjectResponseModel {
  bool? ok;
  dynamic observacion;
  ResumenMateria? datos;
  bool? verNotas;
  bool?exit;

  PersonalSubjectResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory PersonalSubjectResponseModel.fromJson(Map<String, dynamic> json) => PersonalSubjectResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : ResumenMateria.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": datos?.toJson(),
  //     "ver_notas": verNotas,
  // };
}

class ResumenMateria {
  List<Menu>? menu;
  Resumen? resumen;
  Actividades? actividades;

  ResumenMateria({
    this.menu,
    this.resumen,
    this.actividades,
  });

  factory ResumenMateria.fromJson(Map<String, dynamic> json) => ResumenMateria(
        menu: json["menu"] == null ? [] : List<Menu>.from(json["menu"]!.map((x) => Menu.fromJson(x))),
        resumen: json["resumen"] == null ? null : Resumen.fromJson(json["resumen"]),
        actividades: json["actividades"] == null ? null : Actividades.fromJson(json["actividades"]),
      );

  // Map<String, dynamic> toJson() => {
  //     "menu": menu == null ? [] : List<dynamic>.from(menu!.map((x) => x.toJson())),
  //     "resumen": resumen?.toJson(),
  //     "actividades": actividades?.toJson(),
  // };
}

class Actividades {
  int? estudiantesSinCalificar;
  int? estudiantesConCorreccion;
  int? estudiantesSinEntregar;
  int? actividadesActivas;
  int? actividadesFinalizanHoy;
  int? totalActividades;

  Actividades({
    this.estudiantesSinCalificar,
    this.estudiantesConCorreccion,
    this.estudiantesSinEntregar,
    required this.actividadesActivas,
    this.actividadesFinalizanHoy,
    this.totalActividades,
  });

  factory Actividades.fromJson(Map<String, dynamic> json) => Actividades(
        estudiantesSinCalificar: json["estudiantesSinCalificar"],
        estudiantesConCorreccion: json["estudiantesConCorreccion"],
        estudiantesSinEntregar: json["estudiantesSinEntregar"],
        actividadesActivas: json["actividadesActivas"],
        actividadesFinalizanHoy: json["actividadesFinalizanHoy"],
        totalActividades: json["totalActividades"],
      );

  // Map<String, dynamic> toJson() => {
  //     "estudiantesSinCalificar": estudiantesSinCalificar,
  //     "estudiantesConCorreccion": estudiantesConCorreccion,
  //     "estudiantesSinEntregar": estudiantesSinEntregar,
  //     "actividadesFinalizanHoy": actividadesFinalizanHoy,
  // };
}

class Menu {
  int? id;
  String? nombre;

  Menu({
    this.id,
    this.nombre,
  });

  factory Menu.fromJson(Map<String, dynamic> json) => Menu(
        id: json["id"],
        nombre: json["nombre"],
      );

  // Map<String, dynamic> toJson() => {
  //     "id": id,
  //     "nombre": nombre,
  // };
}

class Resumen {
  int? incidencias;
  int? justificaciones;
  int? recursos;

  Resumen({
    this.incidencias,
    this.justificaciones,
    this.recursos,
  });

  factory Resumen.fromJson(Map<String, dynamic> json) => Resumen(
        incidencias: json["incidencias"],
        justificaciones: json["justificaciones"],
        recursos: json["recursos"],
      );

  // Map<String, dynamic> toJson() => {
  //     "incidencias": incidencias,
  //     "justificaciones": justificaciones,
  //     "recursos": recursos,
  // };
}
