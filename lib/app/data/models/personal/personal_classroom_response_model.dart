// To parse this JSON data, do
//
//     final personalCalssroomResponseModel = personalCalssroomResponseModelFromJson(jsonString);

import 'dart:convert';

PersonalCalssroomResponseModel personalCalssroomResponseModelFromJson(String str) => PersonalCalssroomResponseModel.fromJson(json.decode(str));

// String personalCalssroomResponseModelToJson(PersonalCalssroomResponseModel data) => json.encode(data.toJson());

class PersonalCalssroomResponseModel {
    bool? ok;
    dynamic observacion;
    Datos? datos;
    bool? verNotas;

    PersonalCalssroomResponseModel({
        this.ok,
        this.observacion,
        this.datos,
        this.verNotas,
    });

    factory PersonalCalssroomResponseModel.fromJson(Map<String, dynamic> json) => PersonalCalssroomResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : Datos.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
    );

    // Map<String, dynamic> toJson() => {
    //     "ok": ok,
    //     "observacion": observacion,
    //     "datos": datos?.toJson(),
    //     "ver_notas": verNotas,
    // };
}

class Datos {
    List<Menu>? menu;
    Resumen? resumen;
    Actividades? actividades;

    Datos({
        this.menu,
        this.resumen,
        this.actividades,
    });

    factory Datos.fromJson(Map<String, dynamic> json) => Datos(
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
    int? actividadesFinalizanHoy;

    Actividades({
        this.estudiantesSinCalificar,
        this.estudiantesConCorreccion,
        this.estudiantesSinEntregar,
        this.actividadesFinalizanHoy,
    });

    factory Actividades.fromJson(Map<String, dynamic> json) => Actividades(
        estudiantesSinCalificar: json["estudiantesSinCalificar"],
        estudiantesConCorreccion: json["estudiantesConCorreccion"],
        estudiantesSinEntregar: json["estudiantesSinEntregar"],
        actividadesFinalizanHoy: json["actividadesFinalizanHoy"],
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
