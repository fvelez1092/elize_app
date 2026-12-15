// To parse this JSON data, do
//
//     final madePaymentsResponseModel = madePaymentsResponseModelFromJson(jsonString);

import 'dart:convert';

MadePaymentsResponseModel madePaymentsResponseModelFromJson(String str) =>
    MadePaymentsResponseModel.fromJson(json.decode(str));

class MadePaymentsResponseModel {
  bool ok;
  dynamic observacion;
  List<MadePayment>? datos;
  bool verNotas;
  bool? exit;

  MadePaymentsResponseModel({
    required this.ok,
    this.observacion,
    required this.datos,
    required this.verNotas,
    this.exit,
  });

  factory MadePaymentsResponseModel.fromJson(Map<String, dynamic> json) =>
      MadePaymentsResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] != null
            ? List<MadePayment>.from(
                json["datos"].map((x) => MadePayment.fromJson(x)))
            : null,
        verNotas: json["ver_notas"] ?? false,
        exit: json["exit"],
      );
}

class MadePayment {
  int id;
  int idperiodo;
  String numero;
  DateTime fechaMovimiento;
  int idflujoMovimiento;
  String flujoMovimiento;
  int idtipoMovimiento;
  String tipoMovimiento;
  int idestadoMovimiento;
  String estadoMovimiento;
  Foto? foto;
  int idcliente;
  String cliente;
  bool estadoCliente;
  DatosFacturacion? datosFacturacion;
  List<dynamic>? tipoPago;
  String total;
  List<TotalPago> totalPago;
  List<MovimientoDetalle> movimientoDetalle;
  String? observacion;
  DateTime fechaCreacion;
  DateTime? fechaActualizacion;
  String creado;
  String? modificado;
  bool estado;
  String archivo;
  String descuento;
  String codigoMatricula;
  int idcursoParalelo;
  String curso;
  String paralelo;
  String seccion;
  String especialidad;
  int idpersonaRepresentante;
  String representante;
  int idpersonaEstudiante;
  dynamic postulacion;
  dynamic comprobante;
  String auditor;
  String ubicacion;
  String nombrePeriodo;
  String cursoParalelo;

  MadePayment({
    required this.id,
    required this.idperiodo,
    required this.numero,
    required this.fechaMovimiento,
    required this.idflujoMovimiento,
    required this.flujoMovimiento,
    required this.idtipoMovimiento,
    required this.tipoMovimiento,
    required this.idestadoMovimiento,
    required this.estadoMovimiento,
    required this.foto,
    required this.idcliente,
    required this.cliente,
    required this.estadoCliente,
    required this.datosFacturacion,
    required this.tipoPago,
    required this.total,
    required this.totalPago,
    required this.movimientoDetalle,
    required this.observacion,
    required this.fechaCreacion,
    required this.fechaActualizacion,
    required this.creado,
    required this.modificado,
    required this.estado,
    required this.archivo,
    required this.descuento,
    required this.codigoMatricula,
    required this.idcursoParalelo,
    required this.curso,
    required this.paralelo,
    required this.seccion,
    required this.especialidad,
    required this.idpersonaRepresentante,
    required this.representante,
    required this.idpersonaEstudiante,
    this.postulacion,
    this.comprobante,
    required this.auditor,
    required this.ubicacion,
    required this.nombrePeriodo,
    required this.cursoParalelo,
  });

  factory MadePayment.fromJson(Map<String, dynamic> json) => MadePayment(
        id: json["id"],
        idperiodo: json["idperiodo"],
        numero: json["numero"],
        fechaMovimiento: DateTime.parse(json["fecha_movimiento"]),
        idflujoMovimiento: json["idflujo_movimiento"],
        flujoMovimiento: json["flujo_movimiento"],
        idtipoMovimiento: json["idtipo_movimiento"],
        tipoMovimiento: json["tipo_movimiento"],
        idestadoMovimiento: json["idestado_movimiento"],
        estadoMovimiento: json["estado_movimiento"],
        foto: json["foto"] == null ? null : Foto.fromJson(json["foto"]),
        idcliente: json["idcliente"],
        cliente: json["cliente"],
        estadoCliente: json["estado_cliente"],
        datosFacturacion: json["datos_facturacion"] != null
            ? DatosFacturacion.fromJson(json["datos_facturacion"])
            : null,
        tipoPago: json["tipo_pago"] is List<dynamic>
            ? List<dynamic>.from(json["tipo_pago"].map((x) => x))
            : null,
        total: json["total"],
        totalPago: List<TotalPago>.from(
            json["total_pago"].map((x) => TotalPago.fromJson(x))),
        movimientoDetalle: List<MovimientoDetalle>.from(
            json["movimiento_detalle"]
                .map((x) => MovimientoDetalle.fromJson(x))),
        observacion: json["observacion"],
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        fechaActualizacion: json["fecha_actualizacion"] == null
            ? null
            : DateTime.parse(json["fecha_actualizacion"]),
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
        archivo: json["archivo"],
        descuento: json["descuento"] ?? '',
        codigoMatricula: json["codigo_matricula"] ?? '',
        idcursoParalelo: json["idcurso_paralelo"],
        curso: json["curso"],
        paralelo: json["paralelo"],
        seccion: json["seccion"],
        especialidad: json["especialidad"],
        idpersonaRepresentante: json["idpersona_representante"],
        representante: json["representante"],
        idpersonaEstudiante: json["idpersona_estudiante"],
        postulacion: json["postulacion"],
        comprobante: json["comprobante"],
        auditor: json["auditor"] ?? '',
        ubicacion: json["ubicacion"],
        nombrePeriodo: json["nombre_periodo"],
        cursoParalelo: json["curso_paralelo"],
      );
}

class DatosFacturacion {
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

  DatosFacturacion({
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

  factory DatosFacturacion.fromJson(Map<String, dynamic> json) =>
      DatosFacturacion(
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
}

class MovimientoDetalle {
  int id;
  int idproducto;
  String producto;
  String tipoProducto;
  DateTime fechaInicio;
  DateTime fechaFin;
  bool recurrente;
  bool obligatorio;
  int idimpuesto;
  String codigoImpuesto;
  String nombreImpuesto;
  int valorImpuesto;
  bool aplicaDescuento;
  dynamic iddescuento;
  dynamic nombreDescuento;
  double descuento;
  dynamic iddescuentoProductoMovimiento;
  num descuentoProductoMovimiento;
  int idestadoMovimiento;
  String estadoMovimiento;
  int cantidad;
  num? precioProductoDeuda;
  List<Precio> precio;
  num deuda;
  List<Pago> pago;
  num? deudaRestante;
  num? pagoReal;
  String descripcion;
  String? archivo;
  String? observacion;
  DateTime fechaCreacion;
  DateTime? fechaActualizacion;
  String creado;
  String? modificado;
  bool estado;

  MovimientoDetalle({
    required this.id,
    required this.idproducto,
    required this.producto,
    required this.tipoProducto,
    required this.fechaInicio,
    required this.fechaFin,
    required this.recurrente,
    required this.obligatorio,
    required this.idimpuesto,
    required this.codigoImpuesto,
    required this.nombreImpuesto,
    required this.valorImpuesto,
    required this.aplicaDescuento,
    this.iddescuento,
    this.nombreDescuento,
    required this.descuento,
    this.iddescuentoProductoMovimiento,
    required this.descuentoProductoMovimiento,
    required this.idestadoMovimiento,
    required this.estadoMovimiento,
    required this.cantidad,
    required this.precioProductoDeuda,
    required this.precio,
    required this.deuda,
    required this.pago,
    required this.deudaRestante,
    required this.pagoReal,
    required this.descripcion,
    required this.archivo,
    required this.observacion,
    required this.fechaCreacion,
    required this.fechaActualizacion,
    required this.creado,
    required this.modificado,
    required this.estado,
  });

  factory MovimientoDetalle.fromJson(Map<String, dynamic> json) =>
      MovimientoDetalle(
        id: json["id"],
        idproducto: json["idproducto"],
        producto: json["producto"],
        tipoProducto: json["tipo_producto"],
        fechaInicio: DateTime.parse(json["fecha_inicio"]),
        fechaFin: DateTime.parse(json["fecha_fin"]),
        recurrente: json["recurrente"],
        obligatorio: json["obligatorio"],
        idimpuesto: json["idimpuesto"],
        codigoImpuesto: json["codigo_impuesto"],
        nombreImpuesto: json["nombre_impuesto"],
        valorImpuesto: json["valor_impuesto"],
        aplicaDescuento: json["aplica_descuento"],
        iddescuento: json["iddescuento"],
        nombreDescuento: json["nombre_descuento"],
        descuento: json["descuento"] != null && json["descuento"] != ""
            ? json["descuento"] is int
                ? json["descuento"].toDouble()
                : json["descuento"]
            : 0,
        iddescuentoProductoMovimiento: json["iddescuento_producto_movimiento"],
        descuentoProductoMovimiento: json["descuento_producto_movimiento"],
        idestadoMovimiento: json["idestado_movimiento"],
        estadoMovimiento: json["estado_movimiento"],
        cantidad: json["cantidad"],
        precioProductoDeuda: json["precio_producto_deuda"],
        precio:
            List<Precio>.from(json["precio"].map((x) => Precio.fromJson(x))),
        deuda: json["deuda"],
        pago: List<Pago>.from(json["pago"].map((x) => Pago.fromJson(x))),
        deudaRestante: json["deuda_restante"],
        pagoReal: json["pago_real"],
        descripcion: json["descripcion"],
        archivo: json["archivo"],
        observacion: json["observacion"],
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        fechaActualizacion: json["fecha_actualizacion"] != null
            ? DateTime.parse(json["fecha_actualizacion"])
            : null,
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );
}

class Pago {
  dynamic valor;
  int fecha;

  Pago({
    required this.valor,
    required this.fecha,
  });

  factory Pago.fromJson(Map<String, dynamic> json) => Pago(
        valor: json["valor"],
        fecha: json["fecha"],
      );
}

class Precio {
  dynamic valor;
  DateTime fecha;

  Precio({
    required this.valor,
    required this.fecha,
  });

  factory Precio.fromJson(Map<String, dynamic> json) => Precio(
        valor: json["valor"],
        fecha: DateTime.parse(json["fecha"]),
      );
}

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
}
