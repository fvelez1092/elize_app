
class MyFiles {
  MyFiles({
    required this.nombre,
    required this.nuevoNombre,
    required this.path,
    this.correccion,
    this.comentario,
    required this.size,
  });

  String nombre;
  String nuevoNombre;
  String path;
  int? correccion;
  String? comentario;
  bool eliminado = false;
  int size;

  factory MyFiles.fromJson(Map<String, dynamic> json) => MyFiles(
        nombre: MyFiles.getStringFromDynamic(json["nombre"]),
        nuevoNombre: MyFiles.getStringFromDynamic(json["nuevo_nombre"]),
        path: MyFiles.getStringFromDynamic(json["path"]),
        correccion: json["correccion"],
        comentario: MyFiles.getStringFromDynamic(json["comentario"]),
        size: json["size"] ?? json["tamano"] ?? 0,
      );

  /// The API may return `false` when a record has no attachments.
  static List<MyFiles> listFromJson(dynamic value) {
    if (value is! List) return <MyFiles>[];
    return value
        .whereType<Map>()
        .map((item) => MyFiles.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  static String getStringFromDynamic(dynamic value) {
    if (value == null) return "";
    if (value is String) {
      return value;
    } else if (value is int) {
      return value.toString();
    } else {
      return "";
    }
  }
// IMPORTANTE PARA QUE HAGA EL POST
  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "path": path,
        "eliminado": eliminado,
        "size": size,
      };
}
