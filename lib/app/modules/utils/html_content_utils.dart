/// Utilidad para manejar las transformaciones de contenido HTML
/// entre diferentes contextos: almacenamiento, edición y previsualización
class HtmlContentUtils {
  /// Prepara el contenido HTML para ser editado en el editor
  /// Elimina elementos que puedan causar problemas en el editor
  /// pero preserva estilos importantes como alineación
  static String prepareForEditing(String htmlContent) {
    if (htmlContent.isEmpty) return '';

    String cleanContent = htmlContent;

    // Preservar el contenido básico pero limpiar elementos problemáticos
    // Mantener estructura básica: <p>, <strong>, <em>, <ul>, <ol>, <li>, <br>, <a>

    // En lugar de eliminar TODOS los estilos, solo eliminar los problemáticos
    // y preservar los importantes como text-align
    cleanContent = _preserveImportantStyles(cleanContent);

    // Asegurar que hay contenido válido
    if (cleanContent.trim() == '<p></p>' ||
        cleanContent.trim() == '<p><br></p>') {
      return '';
    }

    return cleanContent;
  }

  /// Preserva estilos importantes y elimina solo los problemáticos
  static String _preserveImportantStyles(String content) {
    // Lista de propiedades CSS importantes que debemos preservar
    const importantProperties = [
      'text-align',
      'list-style-type', // Para listas
    ];

    // Procesar cada atributo style
    return content.replaceAllMapped(
      RegExp(r'\s*style\s*=\s*"([^"]*)"'),
      (match) {
        String styleContent = match.group(1)!;

        // Dividir en propiedades individuales
        List<String> properties = styleContent.split(';');
        List<String> preservedProperties = [];

        for (String property in properties) {
          String trimmedProperty = property.trim();
          if (trimmedProperty.isEmpty) continue;

          // Verificar si es una propiedad importante
          for (String important in importantProperties) {
            if (trimmedProperty.toLowerCase().startsWith('$important:')) {
              preservedProperties.add(trimmedProperty);
              break;
            }
          }
        }

        // Si hay propiedades preservadas, mantener el atributo style
        if (preservedProperties.isNotEmpty) {
          return ' style="${preservedProperties.join('; ')}"';
        }

        // Si no hay propiedades importantes, eliminar el atributo
        return '';
      },
    );
  }
  /// Procesa el contenido del editor para almacenamiento
  /// Decodifica escapes Unicode y limpia caracteres problemáticos
  static String prepareForStorage(String editorContent) {
    if (editorContent.isEmpty) return '';

    String cleanContent = editorContent.trim();

    // Decodificar escapes Unicode (\u003C -> <, etc.)
    cleanContent = _decodeUnicodeEscapes(cleanContent);

    // PRIMERO: Corregir backslashes que reemplazaron comillas
    // Esto debe hacerse ANTES de normalizar backslashes duplicados
    cleanContent = _fixReplacedQuotes(cleanContent);

    // Limpiar escapes de caracteres específicos que son problemáticos en HTML
    // Solo limpiar escapes que definitivamente son problemáticos
    cleanContent = cleanContent.replaceAll(r'\#', '#'); // \# -> #
    cleanContent = cleanContent.replaceAll(r'\"', '"'); // \" -> "
    cleanContent = cleanContent.replaceAll(r'\>', '>'); // \> -> >
    cleanContent = cleanContent.replaceAll(r'\<', '<'); // \< -> <

    // Normalizar backslashes duplicados que pueden ser creados por el editor
    // Esta es la clave para evitar la duplicación de backslashes
    cleanContent = cleanContent.replaceAll(r'\\', r'\'); // \\ -> \

    // Solo limpiar backslashes al final de línea que claramente son errores
    // Ser más específico: solo si está al final absoluto después de > o al final de string
    cleanContent = cleanContent.replaceAll(RegExp(r'\\(?=>|$)'), '');

    return cleanContent;
  }

  /// Decodifica escapes Unicode como \u003C a caracteres normales
  static String _decodeUnicodeEscapes(String input) {
    return input.replaceAllMapped(
      RegExp(r'\\u([0-9a-fA-F]{4})'),
      (match) {
        final codeUnit = int.parse(match.group(1)!, radix: 16);
        return String.fromCharCode(codeUnit);
      },
    );
  }
  /// Formatea el contenido HTML para mostrar en previsualización
  /// Simplemente asegura que el HTML sea válido para mostrar
  static String formatForDisplay(String htmlContent) {
    if (htmlContent.isEmpty) {
      return "Agrega las directrices para realizar la actividad";
    }

    // Simplemente devolver el contenido tal como está
    // Si está bien formateado después de prepareForStorage, debería mostrarse bien
    return htmlContent;
  }

  /// Verifica si el contenido es HTML válido o texto plano
  static bool isHtmlContent(String content) {
    if (content.isEmpty) return false;

    // Buscar tags HTML básicos
    return content.contains(RegExp(r'<[^>]+>'));
  }

  /// Convierte texto plano a HTML básico si es necesario
  static String ensureHtmlFormat(String content) {
    if (content.isEmpty) return '';

    if (!isHtmlContent(content)) {
      // Es texto plano, convertir a HTML básico
      return '<p>${content.replaceAll('\n', '<br>')}</p>';
    }

    return content;
  }  
  /// Corrige backslashes que podrían haber reemplazado comillas
  /// Usa patrones contextuales en lugar de palabras específicas
  static String _fixReplacedQuotes(String input) {
    String result = input;
    
    // Enfoque basado en PATRONES CONTEXTUALES en lugar de palabras específicas:
    
    // 1. Patrón: \palabra\ donde la palabra está rodeada por espacios o signos de puntuación
    //    PERO solo si NO parece ser una ruta de archivo
    result = result.replaceAllMapped(
      RegExp(r'(\s|>)\\([a-zA-ZáéíóúÁÉÍÓÚñÑ]+(?:\s+[a-zA-ZáéíóúÁÉÍÓÚñÑ]+)*)\\(\s|<|$)'),
      (match) {
        String before = match.group(1)!;
        String content = match.group(2)!;
        String after = match.group(3)!;
        
        // NO convertir si parece ser una ruta de archivo
        if (content.contains('Program Files') || 
            content.contains('Windows') ||
            content.contains('Users') ||
            content.contains('AppData') ||
            RegExp(r'^[A-Z]:\\').hasMatch(before + content)) {
          return match.group(0)!; // Devolver sin cambios
        }
        
        // Convertir solo si parece ser texto entre comillas
        return '$before"$content"$after';
      },
    );
    
    // 2. Casos especiales para backslashes duplicados que NO son comillas
    //    Por ejemplo: \\varios\\ → \varios (mantener como backslash literal)
    result = result.replaceAllMapped(
      RegExp(r'\\\\([a-zA-ZáéíóúÁÉÍÓÚñÑ]+)\\\\'),
      (match) => '\\${match.group(1)}',
    );
    
    return result;
  }
}
