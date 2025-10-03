/// Datos de ejemplo para conceptos de pago en pasarela
/// 
/// Este archivo contiene una lista de conceptos de pago de prueba (Shoes)
/// utilizados para demostración del flujo de pagos en la pasarela.
/// 
/// NOTA: En producción, estos datos deben venir del backend mediante
/// PasarelaController.getPasarelaPagos()
/// 
/// Estructura de cada concepto:
/// - name: Nombre del concepto de pago
/// - price: Precio formateado como string
/// - total/base0/base12/iva: Desglose tributario
/// - urlimage: Ruta del asset de imagen principal
/// - description: Descripción del concepto
/// - category: Categoría del concepto
/// - images: Array de URLs de imágenes adicionales
/// - size: Array de opciones/variantes disponibles

import 'package:elize/app/data/models/representative/pasarela/shoes.dart';

/// Lista de conceptos de pago de ejemplo
/// 
/// Utilizada en:
/// - pasarela_view.dart: Muestra grid de conceptos
/// - carousel_card.dart: Carrusel de conceptos destacados
final List<Shoes> dummyArrival = [
  Shoes(
    name: "Matrícula 2025",
    price: "\$250.00",
    total: 250.00,
    base0: 0.00,
    base12: 223.21,
    iva: 26.79,
    urlimage: "assets/images/logo-apolo-color-medium.PNG",
    description: "Pago de matrícula para el año lectivo 2025. Incluye seguro estudiantil y carnet de estudiante.",
    category: "Pagos Académicos",
    images: [
      "assets/images/logo-apolo-color-medium.PNG",
    ],
    size: ["Matrícula Completa"],
  ),
  Shoes(
    name: "Pensión Mensual",
    price: "\$120.00",
    total: 120.00,
    base0: 0.00,
    base12: 107.14,
    iva: 12.86,
    urlimage: "assets/images/logo-apolo-nombre-small.png",
    description: "Pago de pensión mensual. Incluye acceso a todas las actividades académicas regulares.",
    category: "Pagos Académicos",
    images: [
      "assets/images/logo-apolo-nombre-small.png",
    ],
    size: ["Mensual"],
  ),
  Shoes(
    name: "Material Didáctico",
    price: "\$45.00",
    total: 45.00,
    base0: 0.00,
    base12: 40.18,
    iva: 4.82,
    urlimage: "assets/images/logo-apolo-white.png",
    description: "Kit de material didáctico para el semestre. Incluye cuadernos, lápices y recursos educativos.",
    category: "Materiales",
    images: [
      "assets/images/logo-apolo-white.png",
    ],
    size: ["Kit Completo"],
  ),
  Shoes(
    name: "Transporte Escolar",
    price: "\$80.00",
    total: 80.00,
    base0: 0.00,
    base12: 71.43,
    iva: 8.57,
    urlimage: "assets/images/apolo-A-color.PNG",
    description: "Servicio de transporte escolar mensual. Incluye ida y vuelta con rutas establecidas.",
    category: "Servicios",
    images: [
      "assets/images/apolo-A-color.PNG",
    ],
    size: ["Mensual", "Semestral"],
  ),
  Shoes(
    name: "Uniforme Escolar",
    price: "\$95.00",
    total: 95.00,
    base0: 0.00,
    base12: 84.82,
    iva: 10.18,
    urlimage: "assets/images/logo-apolo-color-and-white.PNG",
    description: "Set completo de uniforme escolar. Incluye 2 camisas, 2 pantalones/faldas y accesorios.",
    category: "Uniformes",
    images: [
      "assets/images/logo-apolo-color-and-white.PNG",
    ],
    size: ["S", "M", "L", "XL"],
  ),
  Shoes(
    name: "Almuerzo Escolar",
    price: "\$65.00",
    total: 65.00,
    base0: 0.00,
    base12: 58.04,
    iva: 6.96,
    urlimage: "assets/images/logo-apolo-nombre.png",
    description: "Plan de alimentación mensual. Incluye almuerzo balanceado de lunes a viernes.",
    category: "Servicios",
    images: [
      "assets/images/logo-apolo-nombre.png",
    ],
    size: ["Mensual"],
  ),
];
