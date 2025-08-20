import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:get/get.dart';

const double heightAppBar = 70;
const double heightAppBar360w = 50;
const double sizeIcons = 27;
const double sizeIcons360w = 23;

const borderRadius = 10.0;

const String dontsNetwork = '¡¡No tienes conexión a internet!!';
const String unexpectedError =
    'Ocurrió un error inesperado. Por favor contáctate con el administrador de la aplicación.';
const String dontCandoIt = 'Accion denegada, no tienes permisos para realizar esta acción.';
// map dias de la semana
const Map<int, String> mapDays = {
  1: 'Lunes',
  2: 'Martes',
  3: 'Miercoles',
  4: 'Jueves',
  5: 'Viernes',
  6: 'Sábado',
  7: 'Domingo',
};
// map to month
const Map<int, String> mapMonths = {
  1: 'enero',
  2: 'febrero',
  3: 'marzo',
  4: 'abril',
  5: 'mayo',
  6: 'junio',
  7: 'Julio',
  8: 'agosto',
  9: 'septiembre',
  10: 'octubre',
  11: 'noviembre',
  12: 'diciembre',
};

const int justyClase = 2;

DashboardController get dashboardController => Get.find();
