// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/global/modules_response_model.dart' show Logo;

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

class LoginResponse {
  LoginResponse({
    required this.ok,
    this.exit,
    required this.observacion,
    required this.instituciones,
  });

  bool ok;
  bool? exit;
  String? observacion;
  List<Institution>? instituciones;

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        instituciones: json["instituciones"] == null
            ? null
            : List<Institution>.from(json["instituciones"].map((x) => Institution.fromJson(x))),
      );

  List institutionsToJson() => List<dynamic>.from(instituciones!.map((x) => x.toJson()));

  static List<Institution> institutionsFromJson(List<dynamic> json) =>
      List<Institution>.from(json.map((x) => Institution.fromJson(x)));
}

// institutions to json
List institutionsToJson(List<Institution> data) => List<dynamic>.from(data.map((x) => x.toJson()));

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
    // required this.recuperacion,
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
  Logo? ultimoLogo;
  Logo? ultimoLogoCorto;
  String? slogan;
  bool puedemodificar;
  // bool recuperacion;
  bool terminos;
  String terminosCondiciones;
  List<TiposAcceso> tiposAccesos;
  String? logoInstitucion;

  factory Institution.fromJson(Map<String, dynamic> json) => Institution(
        cedula: json["cedula"],
        nombresUsuario: json["nombres_usuario"],
        idpersona: json["idpersona"],
        idusuario: json["idusuario"],
        idinstitucion: json["idinstitucion"],
        institucion: json["institucion"],
        ultimoLogo: json["ultimo_logo"] == null ? null : Logo.fromJson(json["ultimo_logo"]),
        ultimoLogoCorto: json["ultimo_logo_corto"] == null ? null : Logo.fromJson(json["ultimo_logo_corto"]),
        slogan: json["slogan"],
        puedemodificar: json["puedemodificar"],
        // recuperacion: json["recuperacion"],
        terminos: json["terminos"],
        terminosCondiciones: json["terminos_condiciones"],
        tiposAccesos: List<TiposAcceso>.from(json["tipos_accesos"].map((x) => TiposAcceso.fromJson(x))),
        logoInstitucion: json["logo_institucion"],
      );

  Map<String, dynamic> toJson() => {
        "cedula": cedula,
        "nombres_usuario": nombresUsuario,
        "idpersona": idpersona,
        "idusuario": idusuario,
        "idinstitucion": idinstitucion,
        "institucion": institucion,
        "ultimo_logo": ultimoLogo?.toJson(),
        "ultimo_logo_corto": ultimoLogoCorto?.toJson(),
        "slogan": slogan,
        "puedemodificar": puedemodificar,
        // "recuperacion": recuperacion,
        "terminos": terminos,
        "terminos_condiciones": terminosCondiciones,
        "tipos_accesos": List<dynamic>.from(tiposAccesos.map((x) => x.toJson())),
        "logo_institucion": logoInstitucion,
      };
}

class TiposAcceso {
  TiposAcceso({
    required this.idtipoAcceso,
    required this.tipoAcceso,
    this.representatives,
    this.datosPersonal,
    this.periodosEstudiante,
  });

  // 1	EMPRESA
  // 2	PERSONAL
  // 3	REPRESENTANTE
  // 4	ESTUDIANTE
  // 5	SOPORTE

  int idtipoAcceso;
  String tipoAcceso;
  List<Representative>? representatives;
  List<Period>? datosPersonal;
  List<Period>? periodosEstudiante;

  factory TiposAcceso.fromJson(Map<String, dynamic> json) => TiposAcceso(
        idtipoAcceso: json["idtipo_acceso"],
        tipoAcceso: json["tipo_acceso"],
        representatives: json["idtipo_acceso"] == 3
            ? List<Representative>.from(json["datos"].map((x) => Representative.fromJson(x)))
            : null,
        datosPersonal:
            json["idtipo_acceso"] == 2 ? List<Period>.from(json["datos"].map((x) => Period.fromJson(x))) : null,
        periodosEstudiante:
            json["idtipo_acceso"] == 4 ? List<Period>.from(json["datos"].map((x) => Period.fromJson(x))) : null,
      );

  Map<String, dynamic> toJson() => {
        "idtipo_acceso": idtipoAcceso,
        "tipo_acceso": tipoAcceso,
        "datos": idtipoAcceso == 3
            ? List<dynamic>.from(representatives!.map((x) => x.toJson()))
            : idtipoAcceso == 2
                ? List<dynamic>.from(datosPersonal!.map((x) => x.toJson()))
                : idtipoAcceso == 4
                    ? List<dynamic>.from(periodosEstudiante!.map((x) => x.toJson()))
                    : null,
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
    // required this.foto,
    // required this.sexo,
    required this.foto,
  });

  int idpersonaEstudiante;
  int idestudiante;
  String estudiante;
  int idmatricula;
  String? curso;
  int idperiodo;
  String periodo;
  // String foto;
  // String sexo;
  Logo? foto;

  factory Representative.fromJson(Map<String, dynamic> json) => Representative(
        idpersonaEstudiante: json["idpersona_estudiante"],
        idestudiante: json["idestudiante"],
        estudiante: json["estudiante"],
        idmatricula: json["idmatricula"],
        curso: json["curso"] ?? json["cursoparalelo"],
        idperiodo: json["idperiodo"],
        periodo: json["periodo"],
        // foto: json["foto"],
        // sexo: json["sexo"],
        foto: json["foto"] != null ? Logo.fromJson(json["foto"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "idpersona_estudiante": idpersonaEstudiante,
        "idestudiante": idestudiante,
        "estudiante": estudiante,
        "idmatricula": idmatricula,
        "curso": curso,

        "cursoparalelo": curso,
        "idperiodo": idperiodo,
        "periodo": periodo,
        // "foto": foto,
        // "sexo": sexo,
        "foto": foto?.toJson(),
      };
}

class Period {
  int idperiodo;
  String periodo;
  // String anioEscolar;
  DateTime? inicio;
  DateTime? fin;
  Logo? logoPeriodo;
  // Logo logoMinisterio;
  Logo? logoPeriodoCorto;
  // Logo? logoReporte;
  // String slogan;
  // int decimales;
  // bool estado;
  List<Rol> roles;
  int? idPersonaEstudiante;

  Period({
    required this.idperiodo,
    required this.periodo,
    // required this.anioEscolar,
    required this.inicio,
    required this.fin,
    required this.logoPeriodo,
    // required this.logoMinisterio,
    required this.logoPeriodoCorto,
    // this.logoReporte,
    // required this.slogan,
    // required this.decimales,
    // required this.estado,
    required this.roles,
    this.idPersonaEstudiante,
  });

  factory Period.fromJson(Map<String, dynamic> json) => Period(
        idperiodo: json["idperiodo"],
        periodo: json["periodo"],
        // anioEscolar: json["anio_escolar"],

        // json["inicio"] = 2022-05-23 tranformar a DateTime =
        inicio: json["inicio"] != null ? DateTime.parse(json["inicio"]) : null,
        fin: json["fin"] != null ? DateTime.parse(json["fin"]) : null,
        logoPeriodo: json["logo_periodo"] != null ? Logo.fromJson(json["logo_periodo"]) : null,
        // logoMinisterio: Logo.fromJson(json["logo_mineduc"]),
        logoPeriodoCorto: json["logo_periodo_corto"] != null ? Logo.fromJson(json["logo_periodo_corto"]) : null,
        // logoReporte: json["logo_reporte"] != null ? Logo.fromJson(json["logo_reporte"]) : null,
        // slogan: json["slogan"],
        // decimales: json["decimales"],
        // estado: json["estado"],
        roles: List<Rol>.from(json["roles"].map((x) => Rol.fromJson(x))),
        idPersonaEstudiante: json["idpersona_estudiante"],
      );

  Map<String, dynamic> toJson() => {
        "idperiodo": idperiodo,
        "periodo": periodo,
        // "anio_escolar": anioEscolar,
        "inicio": inicio?.toIso8601String(),
        "fin": fin?.toIso8601String(),
        "logo_periodo": logoPeriodo?.toJson(),
        // "logo_mineduc": logoMinisterio.toJson(),
        "logo_periodo_corto": logoPeriodoCorto?.toJson(),
        // "logo_reporte": logoReporte?.toJson(),
        // "slogan": slogan,
        // "decimales": decimales,
        // "estado": estado,
        "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
        "idpersona_estudiante": idPersonaEstudiante,
      };
}

class Rol {
  int idrol;
  String rol;

  Rol({
    required this.idrol,
    required this.rol,
  });

  factory Rol.fromJson(Map<String, dynamic> json) => Rol(
        idrol: json["idrol"],
        rol: json["rol"],
      );

  Map<String, dynamic> toJson() => {
        "idrol": idrol,
        "rol": rol,
      };
}
