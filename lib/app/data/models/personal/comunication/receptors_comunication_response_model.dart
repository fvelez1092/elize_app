// To parse this JSON data, do
//
//     final receptorsStudentResponseModel = receptorsStudentResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';

ReceptorsStudentResponseModel receptorsStudentResponseModelFromJson(String str) =>
    ReceptorsStudentResponseModel.fromJson(json.decode(str));

// String receptorsStudentResponseModelToJson(ReceptorsStudentResponseModel data) => json.encode(data.toJson());

class ReceptorsStudentResponseModel {
  bool? ok;
  dynamic observacion;
  List<Repector>? datos;
  bool? verNotas;
  bool? exit;

  ReceptorsStudentResponseModel({this.ok, this.observacion, this.datos, this.verNotas, this.exit});

  factory ReceptorsStudentResponseModel.fromJson(Map<String, dynamic> json) => ReceptorsStudentResponseModel(
      ok: json["ok"],
      observacion: json["observacion"],
      datos: json["datos"] == null ? [] : List<Repector>.from(json["datos"]!.map((x) => Repector.fromJson(x))),
      verNotas: json["ver_notas"],
      exit: json["exit"]);

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //     "ver_notas": verNotas,
  // };
}

class Repector {
  Foto? foto;
  String? cursoParalelo;
  String? representante;
  String? nombre;
  int? idPersonaEstudiante;
  int? idPersonaRepresentante;
  int? idPersona;
  RxBool selected;

  Repector(
      {this.foto,
      this.cursoParalelo,
      this.representante,
      this.nombre,
      this.idPersonaEstudiante,
      this.idPersonaRepresentante,
      this.idPersona,
      required this.selected});

  factory Repector.fromJson(Map<String, dynamic> json) => Repector(
      foto: json["foto"] == null ? null : Foto.fromJson(json["foto"]),
      cursoParalelo: json["cursoParalelo"],
      representante: json["representante"],
      nombre: json["nombre"],
      idPersonaEstudiante: json["idPersonaEstudiante"],
      idPersonaRepresentante: json["idPersonaRepresentante"],
      idPersona: json["idPersona"],
      selected: false.obs);

  // Map<String, dynamic> toJson() => {
  //     "foto": foto?.toJson(),
  //     "cursoParalelo": cursoParalelo,
  //     "representante": representante,
  //     "nombre": nombre,
  //     "idPersonaEstudiante": idPersonaEstudiante,
  //     "idPersonaRepresentante": idPersonaRepresentante,
  //     "idPersona": idPersona
  // };
}

class Foto {
  String? nombre;
  String? nuevoNombre;
  String? thumbnail;
  String? path;

  Foto({
    this.nombre,
    this.nuevoNombre,
    this.thumbnail,
    this.path,
  });

  factory Foto.fromJson(Map<String, dynamic> json) => Foto(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"],
        thumbnail: json["thumbnail"],
        path: json["path"],
      );

  // Map<String, dynamic> toJson() => {
  //     "nombre": nombre,
  //     "nuevo_nombre": nuevoNombre,
  //     "thumbnail": thumbnail,
  //     "path": path,
  // };
}

// class EnumValues<T> {
//     Map<String, T> map;
//     late Map<T, String> reverseMap;

//     EnumValues(this.map);

//     Map<T, String> get reverse {
//             reverseMap = map.map((k, v) => MapEntry(v, k));
//             return reverseMap;
//     }
// }
