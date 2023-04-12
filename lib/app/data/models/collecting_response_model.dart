// To parse this JSON data, do
//
//     final colecturiaResponseModel = colecturiaResponseModelFromJson(jsonString);

import 'dart:convert';

CollectingResponseModel colecturiaResponseModelFromJson(String str) => CollectingResponseModel.fromJson(json.decode(str));

String colecturiaResponseModelToJson(CollectingResponseModel data) => json.encode(data.toJson());

class CollectingResponseModel {
    CollectingResponseModel({
        required this.ok,
        required this.observacion,
        required this.datos,
        required this.verNotas,
    });

    bool ok;
    dynamic observacion;
    ProductsCollecting datos;
    bool verNotas;

    factory CollectingResponseModel.fromJson(Map<String, dynamic> json) => CollectingResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: ProductsCollecting.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos.toJson(),
        "ver_notas": verNotas,
    };
}

class ProductsCollecting {
    ProductsCollecting({
        required this.idpersona,
        required this.idperiodo,
        required this.idmatricula,
        required this.idCliente,
        required this.idCurso,
        required this.productos,
        required this.productosCliente,
    });

    int idpersona;
    int idperiodo;
    int idmatricula;
    int idCliente;
    int idCurso;
    List<dynamic> productos;
    List<ProductosCliente> productosCliente;

    factory ProductsCollecting.fromJson(Map<String, dynamic> json) => ProductsCollecting(
        idpersona: json["idpersona"],
        idperiodo: json["idperiodo"],
        idmatricula: json["idmatricula"],
        idCliente: json["idCliente"],
        idCurso: json["idCurso"],
        productos: List<dynamic>.from(json["productos"].map((x) => x)),
        productosCliente: List<ProductosCliente>.from(json["productosCliente"].map((x) => ProductosCliente.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "idpersona": idpersona,
        "idperiodo": idperiodo,
        "idmatricula": idmatricula,
        "idCliente": idCliente,
        "idCurso": idCurso,
        "productos": List<dynamic>.from(productos.map((x) => x)),
        "productosCliente": List<dynamic>.from(productosCliente.map((x) => x.toJson())),
    };
}

class ProductosCliente {
    ProductosCliente({
        required this.iddeuda,
        required this.idmovimiento,
        required this.idmovimientoDetalle,
        required this.numero,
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
        required this.precioPostulacion,
        required this.cantidad,
        required this.pagado,
        required this.totalPago,
        required this.iddescuento,
        required this.descuento,
        required this.productosClienteNombreDescuento,
        required this.productosClientePorcentajeDescuento,
        required this.estado,
        required this.archivo,
        required this.observacion,
        required this.fechaCreacion,
        required this.fechaMovimiento,
        required this.creado,
        required this.modificado,
        required this.cantidadOriginal,
        required this.nuevo,
        required this.caso,
        required this.tipoAccion,
        required this.nombreDescuento,
        required this.porcentajeDescuento,
        required this.descuentoMostrarEtiqueta,
        required this.descuentoEtiqueta,
        required this.descuentoOriginal,
    });

    int iddeuda;
    int idmovimiento;
    int idmovimientoDetalle;
    String numero;
    int idproducto;
    String producto;
    bool recurrente;
    bool obligatorio;
    bool aplicaDescuento;
    int idimpuesto;
    String codigoImpuesto;
    NombreImpuesto nombreImpuesto;
    int valorImpuesto;
    DateTime fechaInicio;
    DateTime fechaFin;
    int idtipoProducto;
    TipoProducto tipoProducto;
    int precio;
    dynamic precioPostulacion;
    int cantidad;
    int pagado;
    List<TotalPago> totalPago;
    dynamic iddescuento;
    int descuento;
    dynamic productosClienteNombreDescuento;
    dynamic productosClientePorcentajeDescuento;
    Estado estado;
    dynamic archivo;
    dynamic observacion;
    DateTime fechaCreacion;
    String fechaMovimiento;
    String creado;
    String modificado;
    int cantidadOriginal;
    bool nuevo;
    Caso caso;
    TipoAccion tipoAccion;
    String nombreDescuento;
    String porcentajeDescuento;
    bool descuentoMostrarEtiqueta;
    String descuentoEtiqueta;
    int descuentoOriginal;

    factory ProductosCliente.fromJson(Map<String, dynamic> json) => ProductosCliente(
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
        nombreImpuesto: nombreImpuestoValues.map[json["nombre_impuesto"]]!,
        valorImpuesto: json["valor_impuesto"],
        fechaInicio: DateTime.parse(json["fecha_inicio"]),
        fechaFin: DateTime.parse(json["fecha_fin"]),
        idtipoProducto: json["idtipo_producto"],
        tipoProducto: tipoProductoValues.map[json["tipo_producto"]]!,
        precio: json["precio"],
        precioPostulacion: json["precio_postulacion"],
        cantidad: json["cantidad"],
        pagado: json["pagado"],
        totalPago: List<TotalPago>.from(json["total_pago"].map((x) => TotalPago.fromJson(x))),
        iddescuento: json["iddescuento"],
        descuento: json["descuento"],
        productosClienteNombreDescuento: json["nombre_descuento"],
        productosClientePorcentajeDescuento: json["porcentaje_descuento"],
        estado: estadoValues.map[json["estado"]]!,
        archivo: json["archivo"],
        observacion: json["observacion"],
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        fechaMovimiento: json["fecha_movimiento"],
        creado: json["creado"],
        modificado: json["modificado"],
        cantidadOriginal: json["cantidadOriginal"],
        nuevo: json["nuevo"],
        caso: casoValues.map[json["caso"]]!,
        tipoAccion: tipoAccionValues.map[json["tipoAccion"]]!,
        nombreDescuento: json["nombreDescuento"],
        porcentajeDescuento: json["porcentajeDescuento"],
        descuentoMostrarEtiqueta: json["descuentoMostrarEtiqueta"],
        descuentoEtiqueta: json["descuentoEtiqueta"],
        descuentoOriginal: json["descuentoOriginal"],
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
        "nombre_impuesto": nombreImpuestoValues.reverse[nombreImpuesto],
        "valor_impuesto": valorImpuesto,
        "fecha_inicio": fechaInicio.toIso8601String(),
        "fecha_fin": fechaFin.toIso8601String(),
        "idtipo_producto": idtipoProducto,
        "tipo_producto": tipoProductoValues.reverse[tipoProducto],
        "precio": precio,
        "precio_postulacion": precioPostulacion,
        "cantidad": cantidad,
        "pagado": pagado,
        "total_pago": List<dynamic>.from(totalPago.map((x) => x.toJson())),
        "iddescuento": iddescuento,
        "descuento": descuento,
        "nombre_descuento": productosClienteNombreDescuento,
        "porcentaje_descuento": productosClientePorcentajeDescuento,
        "estado": estadoValues.reverse[estado],
        "archivo": archivo,
        "observacion": observacion,
        "fecha_creacion": fechaCreacion.toIso8601String(),
        "fecha_movimiento": fechaMovimiento,
        "creado": creado,
        "modificado": modificado,
        "cantidadOriginal": cantidadOriginal,
        "nuevo": nuevo,
        "caso": casoValues.reverse[caso],
        "tipoAccion": tipoAccionValues.reverse[tipoAccion],
        "nombreDescuento": nombreDescuento,
        "porcentajeDescuento": porcentajeDescuento,
        "descuentoMostrarEtiqueta": descuentoMostrarEtiqueta,
        "descuentoEtiqueta": descuentoEtiqueta,
        "descuentoOriginal": descuentoOriginal,
    };
}

enum Caso { CLIENTES }

final casoValues = EnumValues({
    "clientes": Caso.CLIENTES
});

enum Estado { PENDIENTE_POR_APROBAR, PENDIENTE }

final estadoValues = EnumValues({
    "PENDIENTE": Estado.PENDIENTE,
    "PENDIENTE POR APROBAR": Estado.PENDIENTE_POR_APROBAR
});

enum NombreImpuesto { IMPUESTO_IVA_0 }

final nombreImpuestoValues = EnumValues({
    "Impuesto Iva 0%": NombreImpuesto.IMPUESTO_IVA_0
});

enum TipoAccion { REGISTRAR }

final tipoAccionValues = EnumValues({
    "registrar": TipoAccion.REGISTRAR
});

enum TipoProducto { SERVICIO }

final tipoProductoValues = EnumValues({
    "SERVICIO": TipoProducto.SERVICIO
});

class TotalPago {
    TotalPago({
        required this.valor,
        required this.fecha,
    });

    int valor;
    DateTime fecha;

    factory TotalPago.fromJson(Map<String, dynamic> json) => TotalPago(
        valor: json["valor"],
        fecha: DateTime.parse(json["fecha"]),
    );

    Map<String, dynamic> toJson() => {
        "valor": valor,
        "fecha": fecha.toIso8601String(),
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
