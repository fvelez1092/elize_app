class User {
  String? id;
  String? name;
  String? ruc;
  String? email;
  String? idTypeAccess;
  String? rol;
  String? phone;
  Modulos? modules;
  bool? ok;
  String? token;
  String? observation;

  User(
      {this.id,
      this.name,
      this.ruc,
      this.email,
      this.idTypeAccess,
      this.rol,
      this.modules,
      this.ok,
      this.token,
      this.phone,
      this.observation});

  factory User.fromJson(Map<String, dynamic> json) => User(
      id: json['_id'],
      name: json['nombres'],
      ruc: json['ruc'],
      email: json['correo'],
      idTypeAccess: json['id_tipo_acceso'],
      rol: json['rol'],
      phone: json['telefono'],
      modules: json['modulos'] is Map
          ? Modulos.fromJson(json['modulos'])
          : json['modulos'],
      ok: json['ok'],
      token: json['token'],
      observation: json['observacion']);

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['nombres'] = name;
    data['ruc'] = ruc;
    data['correo'] = email;
    data['id_tipo_acceso'] = idTypeAccess;
    data['rol'] = rol;
    data['telefono'] = phone;
    if (modules != null) {
      data['modulos'] = modules!.toJson();
    }
  

    data['token'] = token;
    return data;
  }
}

class Modulos {
  Principal? principal;

  Configuraciones? configuraciones;

  Modulos({this.principal, this.configuraciones});

  Modulos.fromJson(Map<String, dynamic> json) {
    principal = json['principal'] != null
        ? Principal?.fromJson(json['principal'])
        : null;
    configuraciones = json['configuraciones'] != null
        ? Configuraciones?.fromJson(json['configuraciones'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (principal != null) {
      data['principal'] = principal!.toJson();
    }
    if (configuraciones != null) {
      data['configuraciones'] = configuraciones!.toJson();
    }
    return data;
  }
}

class Principal {
  Dashboard? dashboard;

  Principal({this.dashboard});

  Principal.fromJson(Map<String, dynamic> json) {
    dashboard = Dashboard.fromJson(json['dashboard']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (dashboard != null) {
      data['dashboard'] = dashboard!.toJson();
    }
    return data;
  }
}

class Dashboard {
  bool? visualizar;

  Dashboard({this.visualizar});

  Dashboard.fromJson(Map<String, dynamic> json) {
    visualizar = json['visualizar'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['visualizar'] = visualizar;
    return data;
  }
}

class Configuraciones {
  Seguridad? seguridad;
  Seguridad? mantenimiento;

  Configuraciones({this.seguridad, this.mantenimiento});

  Configuraciones.fromJson(Map<String, dynamic> json) {
    seguridad = json['seguridad'] != null
        ? Seguridad?.fromJson(json['seguridad'])
        : null;
    mantenimiento = Seguridad?.fromJson(json['mantenimiento']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (seguridad != null) {
      data['seguridad'] = seguridad!.toJson();
    }
    if (mantenimiento != null) {
      data['mantenimiento'] = mantenimiento!.toJson();
    }
    return data;
  }
}

class Seguridad {
  bool? visualizar;
  bool? registrar;
  bool? modificar;
  bool? eliminar;

  Seguridad({this.visualizar, this.registrar, this.modificar, this.eliminar});

  Seguridad.fromJson(Map<String, dynamic> json) {
    visualizar = json['visualizar'];
    registrar = json['registrar'];
    modificar = json['modificar'];
    eliminar = json['eliminar'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['visualizar'] = visualizar;
    data['registrar'] = registrar;
    data['modificar'] = modificar;
    data['eliminar'] = eliminar;
    return data;
  }
}



class Year {
  int year;
  // int total;
  double total;
  double max;

  List<Month> months;

  Year({required this.year, required this.months, required this.total, required this.max});
}

class Month {
  int month;
  String name;
  double max;
  double total;
  List<Day> days;

  Month(
      {required this.month,
      required this.name,
      required this.days,
      required this.total,
      required this.max});
}

class Day {
  int day;
  double total;

  Day({required this.day, required this.total});
}
