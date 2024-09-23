// To parse this JSON data, do
//
//     final modulosResponse = modulosResponseFromJson(jsonString);

import 'dart:convert';

ModulesResponse modulosResponseFromJson(String str) => ModulesResponse.fromJson(json.decode(str));

String modulosResponseToJson(ModulesResponse data) => json.encode(data.toJson());

class ModulesResponse {
  ModulesResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.cedula,
    required this.nombresUsuario,
    required this.sexo,
    required this.fotoPerfil,
    required this.idpersonaEstudiante,
    required this.terminosCondiciones,
    required this.representados,
    required this.tipoAcceso,
    required this.institucion,
    required this.logoPeriodo,
    required this.puedemodificar,
    required this.recuperacion,
    required this.version,
    required this.modulos,
    // required this.rutaFotoPerfil,
    required this.token,
  });

  bool ok;
  bool? exit;
  String observacion;
  String? cedula;
  String nombresUsuario;
  String? sexo;
  Logo? fotoPerfil;
  int idpersonaEstudiante;
  String terminosCondiciones;
  List<Representado>? representados;
  String? tipoAcceso;
  String institucion;
  Logo? logoPeriodo;
  bool puedemodificar;
  bool recuperacion;
  String version;
  List<Module> modulos;
  // String rutaFotoPerfil;
  String token;

  factory ModulesResponse.fromJson(Map<String, dynamic> json) => ModulesResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        cedula: json["cedula"],
        nombresUsuario: json["nombres_usuario"] ?? '',
        sexo: json["sexo"],
        fotoPerfil: json["foto_perfil"] == null ? null : Logo.fromJson(json["foto_perfil"]),
        idpersonaEstudiante: json["idpersona_estudiante"] ?? 0,
        terminosCondiciones: json["terminos_condiciones"] ?? '',
        representados: json["representados"] == null
            ? null
            : List<Representado>.from(json["representados"].map((x) => Representado.fromJson(x))),
        tipoAcceso: json["tipo_acceso"],
        institucion: json["institucion"] ?? '',
        logoPeriodo: json["logo_periodo"] == null ? null : Logo.fromJson(json["logo_periodo"]),
        puedemodificar: json["puedemodificar"] ?? false,
        recuperacion: json["recuperacion"] ?? false,
        version: json["version"] ?? '',
        modulos: json["modulos"] == null ? [] : List<Module>.from(json["modulos"].map((x) => Module.fromJson(x))),
        // rutaFotoPerfil: json["ruta_foto_perfil"] ?? '',
        token: json["token"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "exit": exit,
        "observacion": observacion,
        "cedula": cedula,
        "nombres_usuario": nombresUsuario,
        "sexo": sexo,
        "foto_perfil": fotoPerfil,
        "idpersona_estudiante": idpersonaEstudiante,
        "terminos_condiciones": terminosCondiciones,
        "representados": representados == null ? null : List<dynamic>.from(representados!.map((x) => x.toJson())),
        "tipo_acceso": tipoAcceso,
        "institucion": institucion,
        "puedemodificar": puedemodificar,
        "recuperacion": recuperacion,
        "version": version,
        "modulos": List<dynamic>.from(modulos.map((x) => x.toJson())),
        // "ruta_foto_perfil": rutaFotoPerfil,
        "token": token,
      };
}

class Module {
  Module({
    required this.id,
    required this.modulo,
    required this.icono,
    required this.gestion,
    required this.url,
    required this.menu,
    required this.descripcion,
    required this.modulosDetalle,
    this.nombreModulo,
    this.menuMovil = true,
  });

  int id;
  String modulo;
  String? icono;
  String gestion;
  String url;
  bool menu;
  String descripcion;
  List<ModulosDetalle>? modulosDetalle;
  String? nombreModulo;
  bool menuMovil;

  factory Module.fromJson(Map<String, dynamic> json) => Module(
        id: json["id"],
        modulo: json["modulo"],
        icono: json["icono_movil"],
        gestion: json["gestion"],
        url: json["url"],
        menu: json["menu"],
        descripcion: json["descripcion"],
        modulosDetalle: json["modulos_detalle"] != null
            ? List<ModulosDetalle>.from(json["modulos_detalle"].map((x) => ModulosDetalle.fromJson(x)))
            : null,
        nombreModulo: json["nombreModulo"],
        menuMovil: json["menu_movil"] ?? true,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "modulo": modulo,
        "icono": icono,
        "gestion": gestion,
        "url": url,
        "menu": menu,
        "descripcion": descripcion,
        "modulos_detalle": modulosDetalle != null ? List<dynamic>.from(modulosDetalle!.map((x) => x.toJson())) : null,
        "nombreModulo": nombreModulo,
        "menu_movil": menuMovil,
      };
}

class ModulosDetalle {
  ModulosDetalle({
    required this.id,
    required this.moduloDetalle,
    required this.url,
    required this.agregado,
    this.tipo,
    required this.actividades,
  });

  int id;
  String moduloDetalle;
  String url;
  bool? agregado;
  String? tipo;
  List<Actividade> actividades;

  factory ModulosDetalle.fromJson(Map<String, dynamic> json) => ModulosDetalle(
        id: json["id"],
        moduloDetalle: json["modulo_detalle"],
        url: json["url"],
        agregado: json["agregado"],
        tipo: json["tipo"],
        actividades: List<Actividade>.from(json["actividades"].map((x) => Actividade.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "modulo_detalle": moduloDetalle,
        "url": url,
        "tipo": tipo,
        "agregado": agregado,
        "actividades": List<dynamic>.from(actividades.map((x) => x.toJson())),
      };
}

class Actividade {
  Actividade({
    required this.id,
    required this.actividad,
    required this.orden,
    required this.privilegios,
  });

  int id;
  String actividad;
  int orden;
  List<Privilegio> privilegios;

  factory Actividade.fromJson(Map<String, dynamic> json) => Actividade(
        id: json["id"],
        actividad: json["actividad"],
        orden: json["orden"],
        privilegios: List<Privilegio>.from(json["privilegios"].map((x) => Privilegio.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "actividad": actividad,
        "orden": orden,
        "privilegios": List<dynamic>.from(privilegios.map((x) => x.toJson())),
      };
}

class Privilegio {
  Privilegio({
    required this.visualizar,
    required this.registrar,
    required this.modificar,
    required this.eliminar,
  });

  bool visualizar;
  bool registrar;
  bool modificar;
  bool eliminar;

  factory Privilegio.fromJson(Map<String, dynamic> json) => Privilegio(
        visualizar: json["visualizar"],
        registrar: json["registrar"],
        modificar: json["modificar"],
        eliminar: json["eliminar"],
      );

  Map<String, dynamic> toJson() => {
        "visualizar": visualizar,
        "registrar": registrar,
        "modificar": modificar,
        "eliminar": eliminar,
      };
}

class Representado {
  Representado({
    required this.idestudiante,
    required this.idpersonaEstudiante,
    required this.idmatricula,
    required this.estudiante,
    required this.sexo,
    required this.codigo,
    // required this.foto,
    required this.idcursoparalelo,
    required this.cursoParalelo,
    // required this.curso,
    // required this.paralelo,
    // required this.seccion,
    // required this.subNivelEstudio,
    required this.idperiodo,
    required this.periodo,
    required this.logoPeriodo,
    required this.logoPeriodoCorto,
    required this.logoReporte,
    required this.logoMineduc,
    required this.rutaFoto,
  });

  int idestudiante;
  int idpersonaEstudiante;
  int idmatricula;
  String estudiante;
  String sexo;
  String codigo;
  // String foto;
  int idcursoparalelo;
  String? cursoParalelo;
  // String curso;
  // String paralelo;
  // String seccion;
  // String subNivelEstudio;
  int idperiodo;
  String periodo;
  Logo? logoPeriodo;
  Logo? logoPeriodoCorto;
  Logo? logoReporte;
  Logo? logoMineduc;
  String? rutaFoto;

  factory Representado.fromJson(Map<String, dynamic> json) => Representado(
        idestudiante: json["idestudiante"],
        idpersonaEstudiante: json["idpersona_estudiante"],
        idmatricula: json["idmatricula"],
        estudiante: json["estudiante"],
        sexo: json["sexo"],
        codigo: json["codigo"],
        // foto: json["foto"],
        idcursoparalelo: json["idcursoparalelo"],
        cursoParalelo: json["cursoparalelo"],
        // curso: json["curso"],
        // paralelo: json["paralelo"],
        // seccion: json["seccion"],
        // subNivelEstudio: json["sub_nivel_estudio"],
        idperiodo: json["idperiodo"],
        periodo: json["periodo"],
        logoPeriodo: json["logo_periodo"] == null ? null : Logo.fromJson(json["logo_periodo"]),
        logoPeriodoCorto: json["logo_periodo_corto"] == null ? null : Logo.fromJson(json["logo_periodo_corto"]),
        logoReporte: json["logo_reporte"] == null ? null : Logo.fromJson(json["logo_reporte"]),
        logoMineduc: json["logo_mineduc"] == null ? null : Logo.fromJson(json["logo_mineduc"]),
        rutaFoto: json["ruta_foto"],
      );

  Map<String, dynamic> toJson() => {
        "idestudiante": idestudiante,
        "idpersona_estudiante": idpersonaEstudiante,
        "idmatricula": idmatricula,
        "estudiante": estudiante,
        "sexo": sexo,
        "codigo": codigo,
        // "foto": foto,
        "idcursoparalelo": idcursoparalelo,
        "cursoparalelo": cursoParalelo,
        // "curso": curso,
        // "paralelo": paralelo,
        // "seccion": seccion,
        // "sub_nivel_estudio": subNivelEstudio,
        "idperiodo": idperiodo,
        "periodo": periodo,
        "logo_periodo": logoPeriodo?.toJson(),
        "logo_periodo_corto": logoPeriodoCorto?.toJson(),
        "logo_reporte": logoReporte?.toJson(),
        "logo_mineduc": logoMineduc?.toJson(),
        "ruta_foto": rutaFoto,
      };
}

class Logo {
  Logo({
    required this.nombre,
    required this.nuevoNombre,
    required this.thumbnail,
    required this.path,
  });

  String nombre;
  String nuevoNombre;
  String? thumbnail;
  String path;

  factory Logo.fromJson(Map<String, dynamic> json) => Logo(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"],
        thumbnail: json["thumbnail"],
        path: json["path"],
      );

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "thumbnail": thumbnail,
        "path": path,
      };
}
