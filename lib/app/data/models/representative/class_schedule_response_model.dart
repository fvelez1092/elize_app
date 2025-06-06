// To parse this JSON data, do
//
//     final classScheduleResponseModel = classScheduleResponseModelFromJson(jsonString);

import 'dart:convert';

ClassScheduleResponseModel classScheduleResponseModelFromJson(String str) =>
    ClassScheduleResponseModel.fromJson(json.decode(str));

// String classScheduleResponseModelToJson(ClassScheduleResponseModel data) => json.encode(data.toJson());

class ClassScheduleResponseModel {
  bool? ok;
  String? observacion;
  Data? datos;
  bool? verNotas;
  bool? exit;

  ClassScheduleResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory ClassScheduleResponseModel.fromJson(Map<String, dynamic> json) => ClassScheduleResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : Data.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": datos?.toJson(),
  //       "ver_notas": verNotas,
  //     };
}

class Data {
  List<Dia>? dias;
  List<Hora>? horas;
  List<List<Horario>>? horario;

  Data({
    this.dias,
    this.horas,
    this.horario,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dias: json["dias"] == null ? [] : List<Dia>.from(json["dias"]!.map((x) => Dia.fromJson(x))),
        horas: json["horas"] == null ? [] : List<Hora>.from(json["horas"]!.map((x) => Hora.fromJson(x))),
        horario: json["horario"] == null
            ? []
            : List<List<Horario>>.from(
                json["horario"]!.map((x) => List<Horario>.from(x.map((x) => Horario.fromJson(x))))),
      );

  // Map<String, dynamic> toJson() => {
  //       "dias": dias == null ? [] : List<dynamic>.from(dias!.map((x) => x.toJson())),
  //       "horas": horas == null ? [] : List<dynamic>.from(horas!.map((x) => x.toJson())),
  //       "horario": horario == null
  //           ? []
  //           : List<dynamic>.from(horario!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
  //     };
}

class Dia {
  int? id;
  int? idperiodo;
  String? nombre;
  int? orden;
  String? observacion;
  String? creado;
  dynamic modificado;
  bool? estado;

  Dia({
    this.id,
    this.idperiodo,
    this.nombre,
    this.orden,
    this.observacion,
    this.creado,
    this.modificado,
    this.estado,
  });

  factory Dia.fromJson(Map<String, dynamic> json) => Dia(
        id: json["id"],
        idperiodo: json["idperiodo"],
        nombre: json["nombre"],
        orden: json["orden"],
        observacion: json["observacion"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "idperiodo": idperiodo,
        "nombre": nombre,
        "orden": orden,
        "observacion": observacion,
        "creado": creado,
        "modificado": modificado,
        "estado": estado,
      };
}

class Horario {
  String? nombre;
  String? alias;
  List<Docente>? docentes;
  String? tipo;
  String? observacion;

  Horario({
    this.nombre,
    this.alias,
    this.docentes,
    this.tipo,
    this.observacion,
  });

  factory Horario.fromJson(Map<String, dynamic> json) => Horario(
        nombre: json["nombre"],
        alias: json["alias"],
        docentes: json["docentes"] == null ? [] : List<Docente>.from(json["docentes"]!.map((x) => Docente.fromJson(x))),
        tipo: json["tipo"],
        observacion: json["observacion"],
      );

  // Map<String, dynamic> toJson() => {
  //       "nombre": nombre,
  //       "alias": alias,
  //       "docentes": docentes == null ? [] : List<dynamic>.from(docentes!.map((x) => x.toJson())),
  //       "tipo": tipo,
  //     };
}

class Docente {
  String? docente;
  int? idcargoDocente;
  int? idpersonaDocente;

  Docente({
    this.docente,
    this.idcargoDocente,
    this.idpersonaDocente,
  });

  factory Docente.fromJson(Map<String, dynamic> json) => Docente(
        docente: json["docente"],
        idcargoDocente: json["idcargo_docente"],
        idpersonaDocente: json["idpersona_docente"],
      );

  // Map<String, dynamic> toJson() => {
  //       "docente": docente,
  //       "idcargo_docente": idcargoDocente,
  //       "idpersona_docente": idpersonaDocente,
  //     };
}



class Hora {
  int? id;
  String? nombre;
  int? idperiodo;
  int? idseccion;
  String? seccion;
  String? horaInicio;
  String? horaFin;
  int? orden;
  String? observacion;
  String? creado;
  String? modificado;
  bool? estado;

  Hora({
    this.id,
    this.nombre,
    this.idperiodo,
    this.idseccion,
    this.seccion,
    this.horaInicio,
    this.horaFin,
    this.orden,
    this.observacion,
    this.creado,
    this.modificado,
    this.estado,
  });

  factory Hora.fromJson(Map<String, dynamic> json) => Hora(
        id: json["id"],
        nombre: json["nombre"],
        idperiodo: json["idperiodo"],
        idseccion: json["idseccion"],
        seccion: json["seccion"],
        horaInicio: json["hora_inicio"],
        horaFin: json["hora_fin"],
        orden: json["orden"],
        observacion: json["observacion"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "nombre": nombre,
  //       "idperiodo": idperiodo,
  //       "idseccion": idseccion,
  //       "seccion": seccion,
  //       "hora_inicio": horaInicio,
  //       "hora_fin": horaFin,
  //       "orden": orden,
  //       "observacion": observacion,
  //       "creado": creado,
  //       "modificado": modificado,
  //       "estado": estado,
  //     };
}

// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;

//   EnumValues(this.map);

//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }
