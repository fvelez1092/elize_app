// To parse this JSON data, do
//
//     final noteResponseModel = noteResponseModelFromJson(jsonString);

import 'dart:convert';

NoteResponseModel noteResponseModelFromJson(String str) =>
    NoteResponseModel.fromJson(json.decode(str));

/// Keeps the preview endpoint payload intact because its `datos` shape differs
/// from the detailed notes endpoint.
class PreviewQualificationResponseModel {
  const PreviewQualificationResponseModel({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  final bool ok;
  final dynamic observacion;
  final dynamic datos;
  final bool verNotas;

  factory PreviewQualificationResponseModel.fromJson(
          Map<String, dynamic> json) =>
      PreviewQualificationResponseModel(
        ok: json['ok'] == true,
        observacion: json['observacion'],
        datos: json['datos'],
        verNotas: json['ver_notas'] == true,
      );
}

// String noteResponseModelToJson(NoteResponseModel data) => json.encode(data.toJson());

class NoteResponseModel {
  NoteResponseModel({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  dynamic observacion;
  Notes? datos;
  bool verNotas;

  factory NoteResponseModel.fromJson(Map<String, dynamic> json) =>
      NoteResponseModel(
        ok: json["ok"] == true,
        observacion: json["observacion"],
        datos:
            json["datos"] is Map && (json["datos"] as Map).containsKey("clases")
                ? Notes.fromJson(json["datos"])
                : null,
        verNotas: json["ver_notas"] == true,
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": datos.toJson(),
  //       "ver_notas": verNotas,
  //     };
}

class Notes {
  Notes({
    required this.clases,
    required this.proyectos,
    required this.tutorias,
    required this.varios,
    required this.promedioGeneral,
    required this.comportamiento,
    required this.notaMaxima,
  });

  Clases clases;
  Proyectos proyectos;
  Tutorias tutorias;
  Tutorias varios;
  PromedioGeneral promedioGeneral;
  Comportamiento comportamiento;
  String notaMaxima;

  factory Notes.fromJson(Map<String, dynamic> json) => Notes(
        clases: Clases.fromJson(json["clases"]),
        proyectos: Proyectos.fromJson(json["proyectos"]),
        tutorias: Tutorias.fromJson(json["tutorias"]),
        varios: Tutorias.fromJson(json["varios"]),
        promedioGeneral: PromedioGeneral.fromJson(json["promedio_general"]),
        comportamiento: Comportamiento.fromJson(json["comportamiento"]),
        notaMaxima: json["nota_maxima"],
      );

  // Map<String, dynamic> toJson() => {
  //       "clases": clases.toJson(),
  //       "proyectos": proyectos.toJson(),
  //       "tutorias": tutorias.toJson(),
  //       "varios": varios.toJson(),
  //     };
}

class Clases {
  Clases({
    required this.detallado,
    required this.grafico,
  });

  ClasesDetallado detallado;
  ClasesGrafico grafico;

  factory Clases.fromJson(Map<String, dynamic> json) => Clases(
        detallado: ClasesDetallado.fromJson(json["detallado"]),
        grafico: ClasesGrafico.fromJson(json["grafico"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "detallado": detallado.toJson(),
  //       "grafico": grafico.toJson(),
  //     };
}

class PromedioGeneral {
  PromedioGeneral({
    required this.promedio,
    required this.cualificacion,
    required this.description,
  });
  String promedio;
  String cualificacion;
  String description;

  factory PromedioGeneral.fromJson(Map<String, dynamic> json) =>
      PromedioGeneral(
        promedio: json["promedio"] ?? '',
        cualificacion: json["cualificacion"] ?? '',
        description: json["descripcion"] ?? '',
      );
}

class Comportamiento {
  Comportamiento({
    required this.promedio,
    required this.cualificacion,
    required this.description,
  });
  String promedio;
  String cualificacion;
  String description;

  factory Comportamiento.fromJson(Map<String, dynamic> json) => Comportamiento(
        promedio: json["promedio"] ?? '',
        cualificacion: json["cualificacion"] ?? '',
        description: json["descripcion"] ?? '',
      );
}

class ClasesDetallado {
  ClasesDetallado({
    required this.cabecera,
    required this.notas,
  });

  List<String> cabecera;
  List notas;

  factory ClasesDetallado.fromJson(Map<String, dynamic> json) =>
      ClasesDetallado(
        cabecera: List<String>.from(json["cabecera"].map((x) => x)),
        notas: json["notas"],
      );

  Map<String, dynamic> toJson() => {
        "cabecera": List<dynamic>.from(cabecera.map((x) => x)),
        "notas": notas,
      };
}

// class Nota {
//     Nota({
//         required this.asignatura,
//         required this.ponderacin,
//         required this.cualificacin,
//     });

//     String asignatura;
//     String ponderacin;
//     String cualificacin;

//     factory Nota.fromJson(Map<String, dynamic> json) => Nota(
//         asignatura: json["Asignatura"],
//         ponderacin: json["Ponderación"],
//         cualificacin: json["Cualificación"],
//     );

//     Map<String, dynamic> toJson() => {
//         "Asignatura": asignatura,
//         "Ponderación": ponderacin,
//         "Cualificación": cualificacin,
//     };
// }

class ClasesGrafico {
  ClasesGrafico({
    required this.asignatura,
    required this.alias,
    required this.promedio,
    required this.rojos,
    required this.junta,
    required this.notaMaxima,
  });

  List<String> asignatura;
  List<String> alias;
  List<String> promedio;
  List<dynamic> rojos;
  List<Junta> junta;
  List<String> notaMaxima;

  factory ClasesGrafico.fromJson(Map<String, dynamic> json) => ClasesGrafico(
        asignatura: List<String>.from(json["asignatura"].map((x) => x)),
        alias: List<String>.from(json["alias"].map((x) => x)),
        promedio: List<String>.from(json["promedio"].map((x) => x)),
        rojos: List<dynamic>.from(json["rojos"].map((x) => x)),
        junta: List<Junta>.from(json["junta"].map((x) => Junta.fromJson(x))),
        notaMaxima: List<String>.from(json["nota_maxima"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "asignatura": List<dynamic>.from(asignatura.map((x) => x)),
        "alias": List<dynamic>.from(alias.map((x) => x)),
        "promedio": List<dynamic>.from(promedio.map((x) => x)),
        "rojos": List<dynamic>.from(rojos.map((x) => x)),
        "junta": List<dynamic>.from(junta.map((x) => x.toJson())),
        "nota_maxima": List<dynamic>.from(notaMaxima.map((x) => x)),
      };
}

class Junta {
  Junta({
    required this.x,
    required this.y,
  });

  double x;
  String y;

  factory Junta.fromJson(Map<String, dynamic> json) => Junta(
        x: json["x"]?.toDouble(),
        y: json["y"],
      );

  Map<String, dynamic> toJson() => {
        "x": x,
        "y": y,
      };
}

class Proyectos {
  Proyectos({
    required this.detallado,
    required this.grafico,
  });

  ProyectosDetallado detallado;
  ProyectosGrafico grafico;

  factory Proyectos.fromJson(Map<String, dynamic> json) => Proyectos(
        detallado: ProyectosDetallado.fromJson(json["detallado"]),
        grafico: ProyectosGrafico.fromJson(json["grafico"]),
      );

  Map<String, dynamic> toJson() => {
        "detallado": detallado.toJson(),
        "grafico": grafico.toJson(),
      };
}

class ProyectosDetallado {
  ProyectosDetallado({
    required this.cabecera,
    required this.notas,
  });

  List<String> cabecera;
  List<dynamic> notas;

  factory ProyectosDetallado.fromJson(Map<String, dynamic> json) =>
      ProyectosDetallado(
        cabecera: List<String>.from(json["cabecera"].map((x) => x)),
        notas: List<dynamic>.from(json["notas"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "cabecera": List<dynamic>.from(cabecera.map((x) => x)),
        "notas": List<dynamic>.from(notas.map((x) => x)),
      };
}

class ProyectosGrafico {
  ProyectosGrafico({
    required this.asignatura,
    required this.promedio,
  });

  List<dynamic> asignatura;
  List<dynamic> promedio;

  factory ProyectosGrafico.fromJson(Map<String, dynamic> json) =>
      ProyectosGrafico(
        asignatura: List<dynamic>.from(json["asignatura"].map((x) => x)),
        promedio: List<dynamic>.from(json["promedio"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "asignatura": List<dynamic>.from(asignatura.map((x) => x)),
        "promedio": List<dynamic>.from(promedio.map((x) => x)),
      };
}

class Tutorias {
  Tutorias({
    required this.detallado,
    required this.grafico,
  });

  ProyectosDetallado detallado;
  TutoriasGrafico grafico;

  factory Tutorias.fromJson(Map<String, dynamic> json) => Tutorias(
        detallado: ProyectosDetallado.fromJson(json["detallado"]),
        grafico: TutoriasGrafico.fromJson(json["grafico"]),
      );

  Map<String, dynamic> toJson() => {
        "detallado": detallado.toJson(),
        "grafico": grafico.toJson(),
      };
}

class TutoriasGrafico {
  TutoriasGrafico();

  factory TutoriasGrafico.fromJson(Map<String, dynamic> json) =>
      TutoriasGrafico();

  Map<String, dynamic> toJson() => {};
}
