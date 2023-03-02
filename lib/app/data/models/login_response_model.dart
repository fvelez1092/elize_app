// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

LoginResponse loginResponseFromJson(String str) =>
    LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  LoginResponse({
    required this.ok,
    required this.observacion,
    required this.instituciones,
  });

  bool ok;
  String observacion;
  List<Institution>? instituciones;

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        ok: json["ok"],
        observacion: json["observacion"],
        instituciones: json["instituciones"] == null
            ? null
            : List<Institution>.from(
                json["instituciones"].map((x) => Institution.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "instituciones": instituciones == null
            ? null
            : List<dynamic>.from(instituciones!.map((x) => x.toJson())),
      };

  List institutionsToJson() =>
      List<dynamic>.from(instituciones!.map((x) => x.toJson()));

  static List<Institution> institutionsFromJson(List<dynamic> json) =>
      List<Institution>.from(json.map((x) => Institution.fromJson(x)));
}

class Institution {
  Institution({
    required this.cedula,
    required this.nombresUsuario,
    required this.idpersona,
    required this.idusuario,
    required this.idinstitucion,
    required this.institucion,
    required this.ultimoLogo,
    required this.ultimoLogoCorto,
    required this.slogan,
    required this.puedemodificar,
    required this.recuperacion,
    required this.terminos,
    required this.terminosCondiciones,
    required this.tiposAccesos,
    required this.logoInstitucion,
  });

  String cedula;
  String nombresUsuario;
  int idpersona;
  int idusuario;
  int idinstitucion;
  String institucion;
  String ultimoLogo;
  String ultimoLogoCorto;
  String slogan;
  bool puedemodificar;
  bool recuperacion;
  bool terminos;
  String terminosCondiciones;
  List<TiposAcceso> tiposAccesos;
  String logoInstitucion;

  factory Institution.fromJson(Map<String, dynamic> json) => Institution(
        cedula: json["cedula"],
        nombresUsuario: json["nombres_usuario"],
        idpersona: json["idpersona"],
        idusuario: json["idusuario"],
        idinstitucion: json["idinstitucion"],
        institucion: json["institucion"],
        ultimoLogo: json["ultimo_logo"],
        ultimoLogoCorto: json["ultimo_logo_corto"],
        slogan: json["slogan"],
        puedemodificar: json["puedemodificar"],
        recuperacion: json["recuperacion"],
        terminos: json["terminos"],
        terminosCondiciones: json["terminos_condiciones"],
        tiposAccesos: List<TiposAcceso>.from(
            json["tipos_accesos"].map((x) => TiposAcceso.fromJson(x))),
        logoInstitucion: json["logo_institucion"],
      );

  Map<String, dynamic> toJson() => {
        "cedula": cedula,
        "nombres_usuario": nombresUsuario,
        "idpersona": idpersona,
        "idusuario": idusuario,
        "idinstitucion": idinstitucion,
        "institucion": institucion,
        "ultimo_logo": ultimoLogo,
        "ultimo_logo_corto": ultimoLogoCorto,
        "slogan": slogan,
        "puedemodificar": puedemodificar,
        "recuperacion": recuperacion,
        "terminos": terminos,
        "terminos_condiciones": terminosCondiciones,
        "tipos_accesos":
            List<dynamic>.from(tiposAccesos.map((x) => x.toJson())),
        "logo_institucion": logoInstitucion,
      };
}

class TiposAcceso {
  TiposAcceso({
    required this.idtipoAcceso,
    required this.tipoAcceso,
    required this.representatives,
  });

  int idtipoAcceso;
  String tipoAcceso;
  List<Representative> representatives;

  factory TiposAcceso.fromJson(Map<String, dynamic> json) => TiposAcceso(
        idtipoAcceso: json["idtipo_acceso"],
        tipoAcceso: json["tipo_acceso"],
        representatives: List<Representative>.from(
            json["datos"].map((x) => Representative.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "idtipo_acceso": idtipoAcceso,
        "tipo_acceso": tipoAcceso,
        "datos": List<dynamic>.from(representatives.map((x) => x.toJson())),
      };
}

class Representative {
  Representative({
    required this.idpersonaEstudiante,
    required this.idestudiante,
    required this.estudiante,
    required this.idmatricula,
    required this.curso,
    required this.idperiodo,
    required this.periodo,
    required this.foto,
    required this.sexo,
    required this.rutaFoto,
  });

  int idpersonaEstudiante;
  int idestudiante;
  String estudiante;
  int idmatricula;
  String curso;
  int idperiodo;
  String periodo;
  String foto;
  String sexo;
  String rutaFoto;

  factory Representative.fromJson(Map<String, dynamic> json) => Representative(
        idpersonaEstudiante: json["idpersona_estudiante"],
        idestudiante: json["idestudiante"],
        estudiante: json["estudiante"],
        idmatricula: json["idmatricula"],
        curso: json["curso"],
        idperiodo: json["idperiodo"],
        periodo: json["periodo"],
        foto: json["foto"],
        sexo: json["sexo"],
        rutaFoto: json["ruta_foto"],
      );

  Map<String, dynamic> toJson() => {
        "idpersona_estudiante": idpersonaEstudiante,
        "idestudiante": idestudiante,
        "estudiante": estudiante,
        "idmatricula": idmatricula,
        "curso": curso,
        "idperiodo": idperiodo,
        "periodo": periodo,
        "foto": foto,
        "sexo": sexo,
        "ruta_foto": rutaFoto,
      };
}
