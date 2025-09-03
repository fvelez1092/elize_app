import 'package:elize/app/modules/utils/my_const.dart';
import 'package:intl/intl.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// FORMAT UTILITIES - Utilidades de formato y tiempo
// ═══════════════════════════════════════════════════════════════════════════════

/// Enumeración para diferentes unidades de tiempo
/// 
/// Antes era "MyTime"
enum TimeUnit {
  months,
  weeks,
  days,
  hours,
  minutes,
  seconds,
}

/// Helper para formateo de fechas, tiempo y valores numéricos
///
/// Este módulo centraliza todas las utilidades relacionadas con:
/// - Formateo de fechas en español
/// - Cálculos de tiempo transcurrido/restante
/// - Conversiones numéricas
/// - Comparaciones de fechas
class FormatHelper {
  // ═══════════════════════════════════════════════════════════════════════════════
  // UTILIDADES NUMÉRICAS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Convierte un número a string, eliminando decimales innecesarios
  ///
  /// Reglas de conversión:
  /// - Si el número es entero (ej: 5.0), retorna sin decimales: "5"
  /// - Si tiene decimales, retorna con 2 decimales máximo: "5.25"
  ///
  /// Parámetros:
  /// - [number]: Número a convertir (int, double, etc.)
  ///
  /// Ejemplo:
  /// ```dart
  /// FormatHelper.cleanNumberString(5.0);    // "5"
  /// FormatHelper.cleanNumberString(5.25);   // "5.25"
  /// FormatHelper.cleanNumberString(5.999);  // "6.00"
  /// ```
  static String cleanNumberString(num number) {
    final intPart = number.toInt();
    final doublePart = number - intPart;

    if (doublePart == 0.0) {
      return intPart.toString();
    }

    return number.toStringAsFixed(2);
  }

  /// Convierte un string hexadecimal a entero
  ///
  /// Acepta formatos con o sin prefijo "0x":
  /// - "0xFF" → 255
  /// - "FF" → 255
  /// - "0x1A2B" → 6699
  ///
  /// Parámetros:
  /// - [hexString]: String en formato hexadecimal
  ///
  /// Retorna:
  /// - Entero equivalente al valor hexadecimal
  ///
  /// Lanza:
  /// - FormatException si el string no es un hexadecimal válido
  static int hexStringToInt(String hexString) {
    // Remover prefijo 0x si existe
    if (hexString.toLowerCase().startsWith('0x')) {
      hexString = hexString.substring(2);
    }

    return int.parse(hexString, radix: 16);
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // CONSTANTES DE TIEMPO
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Mapeo de unidades de tiempo a sus representaciones en español
  /// 
  /// Antes era "timeValues"
  static const Map<TimeUnit, String> timeUnitLabels = {
    TimeUnit.months: 'meses',
    TimeUnit.weeks: 'semanas',
    TimeUnit.days: 'días',
    TimeUnit.hours: 'horas',
    TimeUnit.minutes: 'minutos',
    TimeUnit.seconds: 'segundos',
  };

  // ═══════════════════════════════════════════════════════════════════════════════
  // CÁLCULOS DE TIEMPO TRANSCURRIDO/RESTANTE
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Calcula el tiempo restante o transcurrido entre dos fechas
  ///
  /// Esta función determina automáticamente si calcular tiempo futuro o pasado
  /// y retorna la representación más apropiada (meses, semanas, días, etc.)
  ///
  /// Parámetros:
  /// - [targetDate]: Fecha objetivo (fecha de entrega, evento, etc.)
  /// - [currentDate]: Fecha actual de referencia
  ///
  /// Retorna un Map con:
  /// - [timeText]: "finaliza en" o "finalizó hace"
  /// - [specificText]: "finaliza el" o "finalizó el"
  /// - [amount]: Cantidad numérica (ej: 5)
  /// - [unit]: Unidad de tiempo (TimeUnit enum)
  ///
  /// Ejemplo:
  /// ```dart
  /// final result = FormatHelper.calculateTimeDistance(
  ///   DateTime.now().add(Duration(days: 3)),
  ///   DateTime.now()
  /// );
  /// // result['timeText'] = "finaliza en"
  /// // result['amount'] = 3
  /// // result['unit'] = TimeUnit.days
  /// ```
  static Map<String, dynamic> calculateTimeDistance(
    DateTime targetDate,
    DateTime currentDate,
  ) {
    final difference = targetDate.difference(currentDate);
    final isPast = difference.isNegative;
    final absDifference = difference.abs();

    // Determinar textos base según si es futuro o pasado
    final timeText = isPast ? "finalizó hace" : "finaliza en";
    final specificText = isPast ? "finalizó el" : "finaliza el";

    // Calcular la unidad y cantidad apropiada
    final timeData = _getAppropriateTimeUnit(absDifference);

    return {
      'timeText': timeText,
      'specificText': specificText,
      'amount': timeData['amount'],
      'unit': timeData['unit'],
    };
  }

  /// Determina la unidad de tiempo más apropiada para mostrar
  ///
  /// Método privado que aplica la lógica de selección de unidades:
  /// - Meses: para diferencias >= 30 días
  /// - Semanas: para diferencias >= 7 días
  /// - Días: para diferencias >= 1 día
  /// - Horas: para diferencias >= 1 hora
  /// - Minutos: para diferencias >= 1 minuto
  /// - Segundos: para el resto
  static Map<String, dynamic> _getAppropriateTimeUnit(Duration difference) {
    // Meses (aproximadamente 30 días = 720 horas)
    if (difference.inHours >= 720) {
      return {
        'amount': (difference.inDays / 30).round(),
        'unit': TimeUnit.months,
      };
    }

    // Semanas (7 días = 168 horas)
    if (difference.inHours >= 168) {
      return {
        'amount': (difference.inDays / 7).round(),
        'unit': TimeUnit.weeks,
      };
    }

    // Días
    if (difference.inHours >= 24) {
      return {
        'amount': difference.inDays,
        'unit': TimeUnit.days,
      };
    }

    // Horas
    if (difference.inHours > 0) {
      return {
        'amount': difference.inHours,
        'unit': TimeUnit.hours,
      };
    }

    // Minutos
    if (difference.inMinutes > 0) {
      return {
        'amount': difference.inMinutes,
        'unit': TimeUnit.minutes,
      };
    }

    // Segundos
    return {
      'amount': difference.inSeconds > 0 ? difference.inSeconds : 0,
      'unit': TimeUnit.seconds,
    };
  }

  /// Formatea un resultado de tiempo en texto legible
  ///
  /// Convierte el resultado de [calculateTimeDistance] en un string
  /// legible para mostrar al usuario.
  ///
  /// Ejemplo:
  /// ```dart
  /// final timeData = FormatHelper.calculateTimeDistance(...);
  /// final text = FormatHelper.formatTimeDistanceText(timeData);
  /// // "finaliza en 3 días" o "finalizó hace 2 horas"
  /// ```
  static String formatTimeDistanceText(Map<String, dynamic> timeData) {
    final timeText = timeData['timeText'] as String;
    final amount = timeData['amount'] as int;
    final unit = timeData['unit'] as TimeUnit;
    final unitLabel = timeUnitLabels[unit] ?? 'unidades';

    return '$timeText $amount $unitLabel';
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // COMPARACIONES DE FECHAS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Compara si dos fechas corresponden al mismo día
  ///
  /// Ignora la hora y compara únicamente año, mes y día.
  /// Útil para determinar si dos eventos ocurren el mismo día.
  ///
  /// Parámetros:
  /// - [date1]: Primera fecha (puede ser null)
  /// - [date2]: Segunda fecha
  ///
  /// Retorna:
  /// - true si ambas fechas corresponden al mismo día
  /// - false si las fechas son diferentes o date1 es null
  static bool isSameDay(DateTime? date1, DateTime date2) {
    if (date1 == null) return false;

    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// Verifica si una fecha está en el futuro
  static bool isFuture(DateTime date, [DateTime? reference]) {
    reference ??= DateTime.now();
    return date.isAfter(reference);
  }

  /// Verifica si una fecha está en el pasado
  static bool isPast(DateTime date, [DateTime? reference]) {
    reference ??= DateTime.now();
    return date.isBefore(reference);
  }

  /// Verifica si una fecha está dentro de un rango
  static bool isDateInRange(DateTime date, DateTime start, DateTime end) {
    return date.isAfter(start) && date.isBefore(end) ||
        isSameDay(date, start) ||
        isSameDay(date, end);
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // FORMATEO DE FECHAS EN ESPAÑOL
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Formatea una fecha en español con formato largo y completo
  ///
  /// Genera un string con formato:
  /// "Lunes 15 de enero del 2024, 14:30:00"
  ///
  /// Parámetros:
  /// - [date]: Fecha a formatear
  /// - [prefix]: Texto inicial opcional (ej: "Fecha: ")
  /// - [includeTime]: Si incluir la hora en el formato
  ///
  /// Ejemplo:
  /// ```dart
  /// FormatHelper.formatDateLong(DateTime.now());
  /// // "Viernes 15 de marzo del 2024, 10:30:15"
  ///
  /// FormatHelper.formatDateLong(
  ///   DateTime.now(),
  ///   prefix: "Entrega: ",
  ///   includeTime: false
  /// );
  /// // "Entrega: viernes 15 de marzo del 2024"
  /// ```
  static String formatDateLong({
    required DateTime date,
    String prefix = "",
    bool includeTime = true,
  }) {
    // Obtener día de la semana
    final dayName = mapDays[date.weekday]!;
    final formattedDayName =
        prefix.isNotEmpty ? " ${dayName.toLowerCase()}" : dayName;

    // Formatear tiempo si es necesario
    final timeString =
        includeTime ? ", ${DateFormat("HH:mm:ss").format(date)}" : "";

    // Construir fecha completa
    final monthName = mapMonths[date.month]!;
    return "$prefix$formattedDayName ${date.day} de $monthName del ${date.year}$timeString";
  }

  /// Formatea una fecha en español con formato corto y compacto
  ///
  /// Genera un string con formato:
  /// "Lun. 15 Mar. 2024 14:30"
  ///
  /// Parámetros:
  /// - [date]: Fecha a formatear
  /// - [prefix]: Texto inicial opcional
  /// - [includeTime]: Si incluir la hora en el formato
  ///
  /// Ejemplo:
  /// ```dart
  /// FormatHelper.formatDateShort(DateTime.now());
  /// // "Vie. 15 Mar. 2024 10:30"
  ///
  /// FormatHelper.formatDateShort(
  ///   DateTime.now(),
  ///   includeTime: false
  /// );
  /// // "Vie. 15 Mar. 2024"
  /// ```
  static String formatDateShort({
    required DateTime date,
    String prefix = "",
    bool includeTime = true,
  }) {
    // Obtener día de la semana abreviado
    final dayName = mapDays[date.weekday]!;
    final formattedDayName =
        prefix.isNotEmpty ? " ${dayName.toLowerCase()}" : dayName;
    final shortDayName = formattedDayName.substring(
        0, formattedDayName.length >= 4 ? 4 : formattedDayName.length);

    // Formatear tiempo si es necesario
    final timeString =
        includeTime ? " ${DateFormat("HH:mm").format(date)}" : "";

    // Construir fecha corta
    final monthName = mapMonths[date.month]!;
    final shortMonthName = monthName.substring(0, 3);

    return "$prefix$shortDayName ${date.day} $shortMonthName. ${date.year}$timeString";
  }

  /// Formatea solo la hora en formato 24h
  ///
  /// Ejemplo: "14:30" o "09:05"
  static String formatTimeOnly(DateTime date) {
    return DateFormat("HH:mm").format(date);
  }

  /// Formatea solo la fecha sin hora
  ///
  /// Ejemplo: "15/03/2024"
  static String formatDateOnly(DateTime date) {
    return DateFormat("dd/MM/yyyy").format(date);
  }

  /// Formatea fecha y hora para uso en APIs (ISO 8601)
  ///
  /// Ejemplo: "2024-03-15T14:30:00.000Z"
  static String formatDateTimeISO(DateTime date) {
    return date.toIso8601String();
  }
}


