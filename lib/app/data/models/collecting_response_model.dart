// To parse this JSON data, do
//
//     final collectingResponseModel = collectingResponseModelFromJson(jsonString);

import 'dart:convert';

CollectingResponseModel collectingResponseModelFromJson(String str) =>
    CollectingResponseModel.fromJson(json.decode(str));

class CollectingResponseModel {
  bool ok;
  dynamic observacion;
  List<DataCollecting>? datos;
  bool? verNotas;

  CollectingResponseModel({
    required this.ok,
    this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory CollectingResponseModel.fromJson(Map<String, dynamic> json) =>
      CollectingResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] != null
            ? List<DataCollecting>.from(
                json["datos"].map((x) => DataCollecting.fromJson(x)))
            : null,
        verNotas: json["ver_notas"],
      );
}

class DataCollecting {
  int id;
  int idpersona;
  int idperiodo;
  int idmatricula;
  String codigoMatricula;
  String cliente;
  DataFacturacion? datosFacturacion;
  // List<Foto?> foto;
  int idcurso;
  int idcursoparalelo;
  String curso;
  String paralelo;
  String seccion;
  String especialidad;
  String ordenCurso;
  dynamic postulacion;
  String? deudaTotal;
  String? deudaPagada;
  String? descuentoTotal;
  String? deudaPendiente;
  List<Producto> productos;
  String observacion;
  String creado;
  String modificado;
  bool estado;
  List<ReglasDescuento> reglasDescuentos;
  String representante;
  String cursoParalelo;

  DataCollecting({
    required this.id,
    required this.idpersona,
    required this.idperiodo,
    required this.idmatricula,
    required this.codigoMatricula,
    required this.cliente,
    required this.datosFacturacion,
    // required this.foto,
    required this.idcurso,
    required this.idcursoparalelo,
    required this.curso,
    required this.paralelo,
    required this.seccion,
    required this.especialidad,
    required this.ordenCurso,
    this.postulacion,
    required this.deudaTotal,
    required this.deudaPagada,
    required this.descuentoTotal,
    required this.deudaPendiente,
    required this.productos,
    required this.observacion,
    required this.creado,
    required this.modificado,
    required this.estado,
    required this.reglasDescuentos,
    required this.representante,
    required this.cursoParalelo,
  });

  factory DataCollecting.fromJson(Map<String, dynamic> json) => DataCollecting(
        id: json["id"],
        idpersona: json["idpersona"],
        idperiodo: json["idperiodo"],
        idmatricula: json["idmatricula"],
        codigoMatricula: json["codigo_matricula"],
        cliente: json["cliente"],
        datosFacturacion: json["datos_facturacion"] != null
            ? DataFacturacion.fromJson(json["datos_facturacion"])
            : null,
        // foto: List<Foto?>.from(json["foto"].map((x) {
        //   // si x es un map vacio, retornar null
        //   if (x.isEmpty) return null;
        //   return Foto.fromJson(x);
        // })),
        idcurso: json["idcurso"],
        idcursoparalelo: json["idcursoparalelo"],
        curso: json["curso"],
        paralelo: json["paralelo"],
        seccion: json["seccion"],
        especialidad: json["especialidad"],
        ordenCurso: json["orden_curso"],
        postulacion: json["postulacion"],
        deudaTotal: json["deuda_total"],
        deudaPagada: json["deuda_pagada"],
        descuentoTotal: json["descuento_total"],
        deudaPendiente: json["deuda_pendiente"],
        productos: json["productos"] == null
            ? []
            : List<Producto>.from(
                json["productos"].map((x) => Producto.fromJson(x))),
        observacion: json["observacion"] ?? "",
        creado: json["creado"],
        modificado: json["modificado"] ?? "",
        estado: json["estado"],
        reglasDescuentos: json["reglas_descuentos"] == null
            ? []
            : List<ReglasDescuento>.from(json["reglas_descuentos"]
                .map((x) => ReglasDescuento.fromJson(x))),
        representante: json["representante"] ?? "",
        cursoParalelo: json["curso_paralelo"] ?? "",
      );
}
// To parse this JSON data, do
//
//     final dataFacturacion = dataFacturacionFromJson(jsonString);

class DataFacturacion {
  int facturarA;
  String relacion;
  int idpersona;
  int idtipoIdentidad;
  String tipoIdentidad;
  int idestadoCivil;
  String estadoCivil;
  String identidad;
  String apellidoPaterno;
  String apellidoMaterno;
  String nombres;
  String celular;
  String correo;
  String direccionTrabajo;
  String direccionVivienda;

  DataFacturacion({
    required this.facturarA,
    required this.relacion,
    required this.idpersona,
    required this.idtipoIdentidad,
    required this.tipoIdentidad,
    required this.idestadoCivil,
    required this.estadoCivil,
    required this.identidad,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.nombres,
    required this.celular,
    required this.correo,
    required this.direccionTrabajo,
    required this.direccionVivienda,
  });

  factory DataFacturacion.fromJson(Map<String, dynamic> json) =>
      DataFacturacion(
        facturarA: json["facturar_a"],
        relacion: json["relacion"],
        idpersona: json["idpersona"],
        idtipoIdentidad: json["idtipo_identidad"],
        tipoIdentidad: json["tipo_identidad"],
        idestadoCivil: json["idestado_civil"],
        estadoCivil: json["estado_civil"],
        identidad: json["identidad"],
        apellidoPaterno: json["apellido_paterno"],
        apellidoMaterno: json["apellido_materno"],
        nombres: json["nombres"],
        celular: json["celular"],
        correo: json["correo"],
        direccionTrabajo: json["direccion_trabajo"],
        direccionVivienda: json["direccion_vivienda"],
      );

  Map<String, dynamic> toJson() => {
        "facturar_a": facturarA,
        "relacion": relacion,
        "idpersona": idpersona,
        "idtipo_identidad": idtipoIdentidad,
        "tipo_identidad": tipoIdentidad,
        "idestado_civil": idestadoCivil,
        "estado_civil": estadoCivil,
        "identidad": identidad,
        "apellido_paterno": apellidoPaterno,
        "apellido_materno": apellidoMaterno,
        "nombres": nombres,
        "celular": celular,
        "correo": correo,
        "direccion_trabajo": direccionTrabajo,
        "direccion_vivienda": direccionVivienda,
      };
}

class Foto {
  String nombre;
  String nuevoNombre;
  String thumbnail;
  String path;

  Foto({
    required this.nombre,
    required this.nuevoNombre,
    required this.thumbnail,
    required this.path,
  });

  factory Foto.fromJson(Map<String, dynamic> json) => Foto(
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

List<Producto> productosFromJson(String str) =>
    List<Producto>.from(json.decode(str).map((x) => Producto.fromJson(x)));

class Producto {
  int iddeuda;
  int? idmovimiento;
  int? idmovimientoDetalle;
  String? numero;
  int idproducto;
  String producto;
  bool recurrente;
  bool obligatorio;
  bool aplicaDescuento;
  int idimpuesto;
  String codigoImpuesto;
  String nombreImpuesto;
  int valorImpuesto;
  DateTime fechaInicio;
  DateTime fechaFin;
  int idtipoProducto;
  String tipoProducto;
  num precio;
  dynamic precioPostulacion;
  int cantidad;
  num deuda;
  List<Map> pago;
  num deudaRestante;
  num? deudaRestante2;
  num? pagoReal;
  num? pagoReal2;
  List<TotalPago>? totalPago;
  dynamic iddescuento;
  dynamic descuento;
  dynamic productoNombreDescuento;
  dynamic productoPorcentajeDescuento;
  String estado;
  String? archivo;
  String? observacion;
  String? fechaCreacion;
  String? fechaMovimiento;
  String? creado;
  dynamic modificado;
  int? cantidadOriginal;
  bool? nuevo;
  String? caso;
  String? tipoAccion;
  String? nombreDescuento;
  dynamic porcentajeDescuento;
  bool descuentoMostrarEtiqueta;
  String? descuentoEtiqueta;
  num? descuentoOriginal;
  num? deudaReal;

  Producto({
    required this.iddeuda,
    this.idmovimiento,
    this.idmovimientoDetalle,
    this.numero,
    required this.idproducto,
    required this.producto,
    required this.recurrente,
    required this.obligatorio,
    required this.aplicaDescuento,
    required this.idimpuesto,
    required this.codigoImpuesto,
    required this.nombreImpuesto,
    required this.valorImpuesto,
    required this.fechaInicio,
    required this.fechaFin,
    required this.idtipoProducto,
    required this.tipoProducto,
    required this.precio,
    this.precioPostulacion,
    required this.cantidad,
    required this.deuda,
    required this.pago,
    required this.deudaRestante,
    this.pagoReal,
    this.totalPago,
    this.iddescuento,
    required this.descuento,
    this.productoNombreDescuento,
    this.productoPorcentajeDescuento,
    required this.estado,
    this.archivo,
    this.observacion,
    this.fechaCreacion,
    this.fechaMovimiento,
    this.creado,
    this.modificado,
    this.cantidadOriginal,
    this.nuevo,
    this.caso,
    this.tipoAccion,
    this.nombreDescuento,
    this.porcentajeDescuento,
    required this.descuentoMostrarEtiqueta,
    this.descuentoEtiqueta,
    this.descuentoOriginal,
    this.deudaReal,
  });

  factory Producto.fromJson(Map<String, dynamic> json) => Producto(
        iddeuda: json["iddeuda"],
        idmovimiento: json["idmovimiento"],
        idmovimientoDetalle: json["idmovimiento_detalle"],
        numero: json["numero"],
        idproducto: json["idproducto"],
        producto: json["producto"],
        recurrente: json["recurrente"],
        obligatorio: json["obligatorio"],
        aplicaDescuento: json["aplica_descuento"],
        idimpuesto: json["idimpuesto"],
        codigoImpuesto: json["codigo_impuesto"],
        nombreImpuesto: json["nombre_impuesto"],
        valorImpuesto: json["valor_impuesto"],
        fechaInicio: DateTime.parse(json["fecha_inicio"]),
        fechaFin: DateTime.parse(json["fecha_fin"]),
        idtipoProducto: json["idtipo_producto"],
        tipoProducto: json["tipo_producto"],
        precio: json["precio"],
        precioPostulacion: json["precio_postulacion"],
        cantidad: json["cantidad"],
        deuda: json["deuda"],
        pago: [],
        deudaRestante: json["deuda_restante"],
        pagoReal: json["pago_real"],
        totalPago: json["total_pago"] == null
            ? []
            : List<TotalPago>.from(
                json["total_pago"]!.map((x) => TotalPago.fromJson(x))),
        iddescuento: json["iddescuento"],
        descuento: json["descuento"],
        productoNombreDescuento: json["nombre_descuento"],
        productoPorcentajeDescuento: json["porcentaje_descuento"],
        estado: json["estado"],
        archivo: json["archivo"],
        observacion: json["observacion"],
        fechaCreacion: json["fecha_creacion"],
        fechaMovimiento: json["fecha_movimiento"],
        creado: json["creado"],
        modificado: json["modificado"],
        cantidadOriginal: json["cantidadOriginal"],
        nuevo: json["nuevo"],
        caso: json["caso"],
        tipoAccion: json["tipoAccion"],
        nombreDescuento: json["nombreDescuento"],
        porcentajeDescuento: json["porcentajeDescuento"],
        descuentoMostrarEtiqueta: json["descuentoMostrarEtiqueta"] ?? false,
        descuentoEtiqueta: json["descuentoEtiqueta"],
        descuentoOriginal: json["descuentoOriginal"],
        deudaReal: json["deudaReal"],
      );

  Map<String, dynamic> toJson() => {
        "iddeuda": iddeuda,
        "idmovimiento": idmovimiento,
        "idmovimiento_detalle": idmovimientoDetalle,
        "numero": numero,
        "idproducto": idproducto,
        "producto": producto,
        "recurrente": recurrente,
        "obligatorio": obligatorio,
        "aplica_descuento": aplicaDescuento,
        "idimpuesto": idimpuesto,
        "codigo_impuesto": codigoImpuesto,
        "nombre_impuesto": nombreImpuesto,
        "valor_impuesto": valorImpuesto,
        "fecha_inicio": fechaInicio.toIso8601String(),
        "fecha_fin": fechaFin.toIso8601String(),
        "idtipo_producto": idtipoProducto,
        "tipo_producto": tipoProducto,
        "precio": precio,
        "precio_postulacion": precioPostulacion,
        "cantidad": cantidad,
        "deuda": deuda,
        "pago": pago,
        "deuda_restante": deudaRestante,
        "pago_real": pagoReal,
        "pagoReal": pagoReal2,
        "deudaRestante": deudaRestante2,
        "total_pago": totalPago == null
            ? []
            : List<dynamic>.from(totalPago!.map((x) => x.toJson())),
        "iddescuento": iddescuento,
        "descuento": descuento,
        "nombre_descuento": productoNombreDescuento,
        "porcentaje_descuento": productoPorcentajeDescuento,
        "estado": estado,
        "archivo": archivo,
        "observacion": observacion,
        "fecha_creacion": fechaCreacion,
        "fecha_movimiento": fechaMovimiento,
        "creado": creado,
        "modificado": modificado,
        "cantidadOriginal": cantidadOriginal,
        "nuevo": nuevo,
        "caso": caso,
        "tipoAccion": tipoAccion,
        "nombreDescuento": nombreDescuento,
        "porcentajeDescuento": porcentajeDescuento,
        "descuentoMostrarEtiqueta": descuentoMostrarEtiqueta,
        "descuentoEtiqueta": descuentoEtiqueta,
        "descuentoOriginal": descuentoOriginal,
        "deudaReal": deudaReal,
      };
}

// enum Estado { PENDIENTE, PENDIENTE_POR_APROBAR }

// final estadoValues = EnumValues({
//   "PENDIENTE": Estado.PENDIENTE,
//   "PENDIENTE POR APROBAR": Estado.PENDIENTE_POR_APROBAR
// });

// enum NombreImpuesto { IMPUESTO_IVA_0 }

// final nombreImpuestoValues =
//     EnumValues({"Impuesto Iva 0%": NombreImpuesto.IMPUESTO_IVA_0});

// enum TipoProducto { SERVICIO }

// final tipoProductoValues = EnumValues({"SERVICIO": TipoProducto.SERVICIO});

class TotalPago {
  dynamic valor;
  DateTime fecha;

  TotalPago({
    required this.valor,
    required this.fecha,
  });

  factory TotalPago.fromJson(Map<String, dynamic> json) => TotalPago(
        valor: json["valor"],
        fecha: DateTime.parse(json["fecha"]),
      );

  Map<String, dynamic> toJson() => {
        "valor": valor,
        "fecha": fecha.toIso8601String(),
      };
}

class ReglasDescuento {
  String iddescuento;
  String nombre;
  String valor;
  bool checked;
  String? diaInicio;
  String? horaInicio;
  String? diaFin;
  String? horaFin;

  ReglasDescuento({
    required this.iddescuento,
    required this.nombre,
    required this.valor,
    required this.checked,
    this.diaInicio,
    this.horaInicio,
    this.diaFin,
    this.horaFin,
  });

  factory ReglasDescuento.fromJson(Map<String, dynamic> json) =>
      ReglasDescuento(
        iddescuento: json["iddescuento"],
        nombre: json["nombre"],
        valor: json["valor"],
        checked: json["checked"],
        diaInicio: json["dia_inicio"],
        horaInicio: json["hora_inicio"],
        diaFin: json["dia_fin"],
        horaFin: json["hora_fin"],
      );

  Map<String, dynamic> toJson() => {
        "iddescuento": iddescuento,
        "nombre": nombre,
        "valor": valor,
        "checked": checked,
        "dia_inicio": diaInicio,
        "hora_inicio": horaInicio,
        "dia_fin": diaFin,
        "hora_fin": horaFin,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
