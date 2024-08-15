// To parse this JSON data, do
//
//     final personalComunicationResponseModel = personalComunicationResponseModelFromJson(jsonString);

import 'dart:convert';

PersonalComunicationResponseModel personalComunicationResponseModelFromJson(String str) => PersonalComunicationResponseModel.fromJson(json.decode(str));

String personalComunicationResponseModelToJson(PersonalComunicationResponseModel data) => json.encode(data.toJson());

class PersonalComunicationResponseModel {
    bool? ok;
    dynamic observacion;
    List<PersonalComunication>? datos;
    bool? verNotas;
    bool? exit;

    PersonalComunicationResponseModel({
        this.ok,
        this.observacion,
        this.datos,
        this.verNotas,
        this.exit,
    });

    factory PersonalComunicationResponseModel.fromJson(Map<String, dynamic> json) => PersonalComunicationResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? [] : List<PersonalComunication>.from(json["datos"]!.map((x) => PersonalComunication.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
        "ver_notas": verNotas,
    };
}

class PersonalComunication {
    int? idencabezado;
    int? idperiodo;
    int? idcategoria;
    int? idtipoComunicacion;
    DatoTipoComunicacion? tipoComunicacion;
    int? idforma;
    int? idprioridad;
    int? idcuandoComunicar;
    int? idemisor;
    int? idrol;
    String? asunto;
    String? detalle;
    bool? favoritoEncabezado;
    bool? importanteEncabezado;
    DateTime? fechaComunicacion;
    String? fechaComunicado;
    String? archivos;
    bool? filtros;
    String? filtrosEmail;
    bool? borrador;
    bool? programado;
    bool? papelera;
    DateTime? fechaCreacionEncabezado;
    DateTime? fechaActualizacionEncabezado;
    String? creadoEncabezado;
    String? modificadoEncabezado;
    bool? estadoEncabezado;
    List<ComunicacionesDetalle>? comunicacionesDetalle;
    Categoria? categoria;
    int? idclasificacion;
    Clasificacion? clasificacion;
    Forma? forma;
    Prioridad? prioridad;
    Emisor? emisor;
    Rol? rol;
    CuandoComunicar? cuandoComunicar;

    PersonalComunication({
        this.idencabezado,
        this.idperiodo,
        this.idcategoria,
        this.idtipoComunicacion,
        this.tipoComunicacion,
        this.idforma,
        this.idprioridad,
        this.idcuandoComunicar,
        this.idemisor,
        this.idrol,
        this.asunto,
        this.detalle,
        this.favoritoEncabezado,
        this.importanteEncabezado,
        this.fechaComunicacion,
        this.fechaComunicado,
        this.archivos,
        this.filtros,
        this.filtrosEmail,
        this.borrador,
        this.programado,
        this.papelera,
        this.fechaCreacionEncabezado,
        this.fechaActualizacionEncabezado,
        this.creadoEncabezado,
        this.modificadoEncabezado,
        this.estadoEncabezado,
        this.comunicacionesDetalle,
        this.categoria,
        this.idclasificacion,
        this.clasificacion,
        this.forma,
        this.prioridad,
        this.emisor,
        this.rol,
        this.cuandoComunicar,
    });

    factory PersonalComunication.fromJson(Map<String, dynamic> json) => PersonalComunication(
        idencabezado: json["idencabezado"],
        idperiodo: json["idperiodo"],
        idcategoria: json["idcategoria"],
        idtipoComunicacion: json["idtipo_comunicacion"],
        tipoComunicacion: datoTipoComunicacionValues.map[json["tipo_comunicacion"]]!,
        idforma: json["idforma"],
        idprioridad: json["idprioridad"],
        idcuandoComunicar: json["idcuando_comunicar"],
        idemisor: json["idemisor"],
        idrol: json["idrol"],
        asunto: json["asunto"],
        detalle: json["detalle"],
        favoritoEncabezado: json["favorito_encabezado"],
        importanteEncabezado: json["importante_encabezado"],
        fechaComunicacion: json["fecha_comunicacion"] == null ? null : DateTime.parse(json["fecha_comunicacion"]),
        fechaComunicado: json["fecha_comunicado"],
        archivos: json["archivos"],
        filtros: json["filtros"],
        filtrosEmail: json["filtros_email"],
        borrador: json["borrador"],
        programado: json["programado"],
        papelera: json["papelera"],
        fechaCreacionEncabezado: json["fecha_creacion_encabezado"] == null ? null : DateTime.parse(json["fecha_creacion_encabezado"]),
        fechaActualizacionEncabezado: json["fecha_actualizacion_encabezado"] == null ? null : DateTime.parse(json["fecha_actualizacion_encabezado"]),
        creadoEncabezado: json["creado_encabezado"],
        modificadoEncabezado: json["modificado_encabezado"],
        estadoEncabezado: json["estado_encabezado"],
        comunicacionesDetalle: json["comunicaciones_detalle"] == null ? [] : List<ComunicacionesDetalle>.from(json["comunicaciones_detalle"]!.map((x) => ComunicacionesDetalle.fromJson(x))),
        categoria: categoriaValues.map[json["categoria"]]!,
        idclasificacion: json["idclasificacion"],
        clasificacion: clasificacionValues.map[json["clasificacion"]]!,
        forma: formaValues.map[json["forma"]]!,
        prioridad: prioridadValues.map[json["prioridad"]]!,
        emisor: emisorValues.map[json["emisor"]]!,
        rol: rolValues.map[json["rol"]]!,
        cuandoComunicar: cuandoComunicarValues.map[json["cuando_comunicar"]]!,
    );

    Map<String, dynamic> toJson() => {
        "idencabezado": idencabezado,
        "idperiodo": idperiodo,
        "idcategoria": idcategoria,
        "idtipo_comunicacion": idtipoComunicacion,
        "tipo_comunicacion": datoTipoComunicacionValues.reverse[tipoComunicacion],
        "idforma": idforma,
        "idprioridad": idprioridad,
        "idcuando_comunicar": idcuandoComunicar,
        "idemisor": idemisor,
        "idrol": idrol,
        "asunto": asunto,
        "detalle": detalle,
        "favorito_encabezado": favoritoEncabezado,
        "importante_encabezado": importanteEncabezado,
        "fecha_comunicacion": fechaComunicacion?.toIso8601String(),
        "fecha_comunicado": fechaComunicado,
        "archivos": archivos,
        "filtros": filtros,
        "filtros_email": filtrosEmail,
        "borrador": borrador,
        "programado": programado,
        "papelera": papelera,
        "fecha_creacion_encabezado": fechaCreacionEncabezado?.toIso8601String(),
        "fecha_actualizacion_encabezado": fechaActualizacionEncabezado?.toIso8601String(),
        "creado_encabezado": creadoEncabezado,
        "modificado_encabezado": modificadoEncabezado,
        "estado_encabezado": estadoEncabezado,
        "comunicaciones_detalle": comunicacionesDetalle == null ? [] : List<dynamic>.from(comunicacionesDetalle!.map((x) => x.toJson())),
        "categoria": categoriaValues.reverse[categoria],
        "idclasificacion": idclasificacion,
        "clasificacion": clasificacionValues.reverse[clasificacion],
        "forma": formaValues.reverse[forma],
        "prioridad": prioridadValues.reverse[prioridad],
        "emisor": emisorValues.reverse[emisor],
        "rol": rolValues.reverse[rol],
        "cuando_comunicar": cuandoComunicarValues.reverse[cuandoComunicar],
    };
}

enum Categoria {
    ENVIADOS
}

final categoriaValues = EnumValues({
    "Enviados": Categoria.ENVIADOS
});

enum Clasificacion {
    ACADMICA,
    GENERAL
}

final clasificacionValues = EnumValues({
    "ACADÉMICA": Clasificacion.ACADMICA,
    "GENERAL": Clasificacion.GENERAL
});

class ComunicacionesDetalle {
    ComunicacionesDetalleTipoComunicacion? tipoComunicacion;
    int? idreceptor;
    String? receptor;
    FotoMatricula? fotoMatricula;
    int? idreceptor2;
    String? receptor2;
    int? idcurso;
    int? idcursoparalelo;
    Curso? curso;
    Paralelo? paralelo;
    Seccion? seccion;
    Especialidad? especialidad;
    bool? estadoMatricula;
    bool? estadoEstudiante;
    bool? agendaVirtual;
    bool? visto;
    DateTime? fechaVisto;
    bool? favoritoDetalle;
    bool? importanteDetalle;
    bool? papeleraDetalle;
    DateTime? fechaCreacionDetalle;
    DateTime? fechaActualizacionDetalle;
    String? creadoDetalle;
    String? modificadoDetalle;
    bool? estadoDetalle;

    ComunicacionesDetalle({
        this.tipoComunicacion,
        this.idreceptor,
        this.receptor,
        this.fotoMatricula,
        this.idreceptor2,
        this.receptor2,
        this.idcurso,
        this.idcursoparalelo,
        this.curso,
        this.paralelo,
        this.seccion,
        this.especialidad,
        this.estadoMatricula,
        this.estadoEstudiante,
        this.agendaVirtual,
        this.visto,
        this.fechaVisto,
        this.favoritoDetalle,
        this.importanteDetalle,
        this.papeleraDetalle,
        this.fechaCreacionDetalle,
        this.fechaActualizacionDetalle,
        this.creadoDetalle,
        this.modificadoDetalle,
        this.estadoDetalle,
    });

    factory ComunicacionesDetalle.fromJson(Map<String, dynamic> json) => ComunicacionesDetalle(
        tipoComunicacion: comunicacionesDetalleTipoComunicacionValues.map[json["tipo_comunicacion"]]!,
        idreceptor: json["idreceptor"],
        receptor: json["receptor"],
        fotoMatricula: json["foto_matricula"] == null ? null : FotoMatricula.fromJson(json["foto_matricula"]),
        idreceptor2: json["idreceptor2"],
        receptor2: json["receptor2"],
        idcurso: json["idcurso"],
        idcursoparalelo: json["idcursoparalelo"],
        curso: cursoValues.map[json["curso"]]!,
        paralelo: paraleloValues.map[json["paralelo"]]!,
        seccion: seccionValues.map[json["seccion"]]!,
        especialidad: especialidadValues.map[json["especialidad"]]!,
        estadoMatricula: json["estado_matricula"],
        estadoEstudiante: json["estado_estudiante"],
        agendaVirtual: json["agenda_virtual"],
        visto: json["visto"],
        fechaVisto: json["fecha_visto"] == null ? null : DateTime.parse(json["fecha_visto"]),
        favoritoDetalle: json["favorito_detalle"],
        importanteDetalle: json["importante_detalle"],
        papeleraDetalle: json["papelera_detalle"],
        fechaCreacionDetalle: json["fecha_creacion_detalle"] == null ? null : DateTime.parse(json["fecha_creacion_detalle"]),
        fechaActualizacionDetalle: json["fecha_actualizacion_detalle"] == null ? null : DateTime.parse(json["fecha_actualizacion_detalle"]),
        creadoDetalle: json["creado_detalle"],
        modificadoDetalle: json["modificado_detalle"],
        estadoDetalle: json["estado_detalle"],
    );

    Map<String, dynamic> toJson() => {
        "tipo_comunicacion": comunicacionesDetalleTipoComunicacionValues.reverse[tipoComunicacion],
        "idreceptor": idreceptor,
        "receptor": receptor,
        "foto_matricula": fotoMatricula?.toJson(),
        "idreceptor2": idreceptor2,
        "receptor2": receptor2,
        "idcurso": idcurso,
        "idcursoparalelo": idcursoparalelo,
        "curso": cursoValues.reverse[curso],
        "paralelo": paraleloValues.reverse[paralelo],
        "seccion": seccionValues.reverse[seccion],
        "especialidad": especialidadValues.reverse[especialidad],
        "estado_matricula": estadoMatricula,
        "estado_estudiante": estadoEstudiante,
        "agenda_virtual": agendaVirtual,
        "visto": visto,
        "fecha_visto": fechaVisto?.toIso8601String(),
        "favorito_detalle": favoritoDetalle,
        "importante_detalle": importanteDetalle,
        "papelera_detalle": papeleraDetalle,
        "fecha_creacion_detalle": fechaCreacionDetalle?.toIso8601String(),
        "fecha_actualizacion_detalle": fechaActualizacionDetalle?.toIso8601String(),
        "creado_detalle": creadoDetalle,
        "modificado_detalle": modificadoDetalle,
        "estado_detalle": estadoDetalle,
    };
}

enum Curso {
    INICIAL_3_AOS,
    THE_1_ERO_BGU,
    THE_1_RO
}

final cursoValues = EnumValues({
    "Inicial 3 años": Curso.INICIAL_3_AOS,
    "1ERO BGU": Curso.THE_1_ERO_BGU,
    "1RO": Curso.THE_1_RO
});

enum Especialidad {
    BACHILLERATO_GENERAL_UNIFICADO,
    EDUCACIN_GENERAL_BSICA,
    EDUCACIN_INICIAL
}

final especialidadValues = EnumValues({
    "BACHILLERATO GENERAL UNIFICADO": Especialidad.BACHILLERATO_GENERAL_UNIFICADO,
    "EDUCACIÓN GENERAL BÁSICA": Especialidad.EDUCACIN_GENERAL_BSICA,
    "EDUCACIÓN INICIAL": Especialidad.EDUCACIN_INICIAL
});

class FotoMatricula {
    String? nombre;
    String? nuevoNombre;
    String? thumbnail;
    String? path;

    FotoMatricula({
        this.nombre,
        this.nuevoNombre,
        this.thumbnail,
        this.path,
    });

    factory FotoMatricula.fromJson(Map<String, dynamic> json) => FotoMatricula(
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

enum Paralelo {
    A
}

final paraleloValues = EnumValues({
    "A": Paralelo.A
});

enum Seccion {
    MATUTINA
}

final seccionValues = EnumValues({
    "MATUTINA": Seccion.MATUTINA
});

enum ComunicacionesDetalleTipoComunicacion {
    COMUNICACIN_GENERAL,
    CONTABILIDAD_TRIBUTACIN_ACTIVIDAD_AULA_DE_CLASES,
    MSICA_ACTIVIDAD_AULA_DE_CLASES
}

final comunicacionesDetalleTipoComunicacionValues = EnumValues({
    "Comunicación general": ComunicacionesDetalleTipoComunicacion.COMUNICACIN_GENERAL,
    "[CONTABILIDAD - TRIBUTACIÓN] Actividad aula de clases": ComunicacionesDetalleTipoComunicacion.CONTABILIDAD_TRIBUTACIN_ACTIVIDAD_AULA_DE_CLASES,
    "[MÚSICA] Actividad aula de clases": ComunicacionesDetalleTipoComunicacion.MSICA_ACTIVIDAD_AULA_DE_CLASES
});

enum CuandoComunicar {
    AHORA_MISMO,
    EN_UNA_FECHA_ESPECFICA
}

final cuandoComunicarValues = EnumValues({
    "AHORA MISMO": CuandoComunicar.AHORA_MISMO,
    "EN UNA FECHA ESPECÍFICA": CuandoComunicar.EN_UNA_FECHA_ESPECFICA
});

enum Emisor {
    HENRY_CHARLES_JUAN_DOCENTE
}

final emisorValues = EnumValues({
    "HENRY CHARLES JUAN (DOCENTE)": Emisor.HENRY_CHARLES_JUAN_DOCENTE
});

enum Forma {
    GRUPAL,
    INDIVIDUAL
}

final formaValues = EnumValues({
    "GRUPAL": Forma.GRUPAL,
    "INDIVIDUAL": Forma.INDIVIDUAL
});

enum Prioridad {
    NORMAL
}

final prioridadValues = EnumValues({
    "NORMAL": Prioridad.NORMAL
});

enum Rol {
    DOCENTE
}

final rolValues = EnumValues({
    "DOCENTE": Rol.DOCENTE
});

enum DatoTipoComunicacion {
    ACTIVIDAD_AULA_DE_CLASES,
    COMUNICACIN_GENERAL
}

final datoTipoComunicacionValues = EnumValues({
    "Actividad aula de clases": DatoTipoComunicacion.ACTIVIDAD_AULA_DE_CLASES,
    "Comunicación general": DatoTipoComunicacion.COMUNICACIN_GENERAL
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
