// To parse this JSON data, do
//
//     final perfilResponseModel = perfilResponseModelFromJson(jsonString);

import 'dart:convert';

PerfilResponseModel perfilResponseModelFromJson(String str) => PerfilResponseModel.fromJson(json.decode(str));

String perfilResponseModelToJson(PerfilResponseModel data) => json.encode(data.toJson());

class PerfilResponseModel {
    bool ok;
    dynamic observacion;
    List<Perfil>? datos;
    bool? verNotas;

    PerfilResponseModel({
        required this.ok,
        this.observacion,
        required this.datos,
        required this.verNotas,
    });

    factory PerfilResponseModel.fromJson(Map<String, dynamic> json) => PerfilResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null :List<Perfil>.from(json["datos"].map((x) => Perfil.fromJson(x))),
        verNotas: json["ver_notas"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos == null ? null : List<dynamic>.from(datos!.map((x) => x.toJson())),
        "ver_notas": verNotas,
    };
}

class Perfil {
    int institucion;
    int id;
    String cedula;
    String apellidoPaterno;
    String apellidoMaterno;
    String nombres;
    String sexo;
    dynamic fechaNacimiento;
    int idestadoCivil;
    String estadoCivil;
    dynamic convencional;
    String celular;
    String correo;
    dynamic correo2;
    int idprovincia;
    String provincia;
    int idcanton;
    String canton;
    int idparroquia;
    String parroquia;
    String direccion;
    dynamic fotoPerfil;
    String rutaFotoPerfil;

    Perfil({
        required this.institucion,
        required this.id,
        required this.cedula,
        required this.apellidoPaterno,
        required this.apellidoMaterno,
        required this.nombres,
        required this.sexo,
        this.fechaNacimiento,
        required this.idestadoCivil,
        required this.estadoCivil,
        this.convencional,
        required this.celular,
        required this.correo,
        this.correo2,
        required this.idprovincia,
        required this.provincia,
        required this.idcanton,
        required this.canton,
        required this.idparroquia,
        required this.parroquia,
        required this.direccion,
        this.fotoPerfil,
        required this.rutaFotoPerfil,
    });

    factory Perfil.fromJson(Map<String, dynamic> json) => Perfil(
        institucion: json["institucion"],
        id: json["id"],
        cedula: json["cedula"],
        apellidoPaterno: json["apellido_paterno"],
        apellidoMaterno: json["apellido_materno"],
        nombres: json["nombres"],
        sexo: json["sexo"],
        fechaNacimiento: json["fecha_nacimiento"],
        idestadoCivil: json["idestado_civil"],
        estadoCivil: json["estado_civil"],
        convencional: json["convencional"],
        celular: json["celular"],
        correo: json["correo"],
        correo2: json["correo2"],
        idprovincia: json["idprovincia"],
        provincia: json["provincia"],
        idcanton: json["idcanton"],
        canton: json["canton"],
        idparroquia: json["idparroquia"],
        parroquia: json["parroquia"],
        direccion: json["direccion"],
        fotoPerfil: json["foto_perfil"],
        rutaFotoPerfil: json["ruta_foto_perfil"],
    );

    Map<String, dynamic> toJson() => {
        "institucion": institucion,
        "id": id,
        "cedula": cedula,
        "apellido_paterno": apellidoPaterno,
        "apellido_materno": apellidoMaterno,
        "nombres": nombres,
        "sexo": sexo,
        "fecha_nacimiento": fechaNacimiento,
        "idestado_civil": idestadoCivil,
        "estado_civil": estadoCivil,
        "convencional": convencional,
        "celular": celular,
        "correo": correo,
        "correo2": correo2,
        "idprovincia": idprovincia,
        "provincia": provincia,
        "idcanton": idcanton,
        "canton": canton,
        "idparroquia": idparroquia,
        "parroquia": parroquia,
        "direccion": direccion,
        "foto_perfil": fotoPerfil,
        "ruta_foto_perfil": rutaFotoPerfil,
    };
}
