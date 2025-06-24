import 'package:flutter_test/flutter_test.dart';
import 'package:elize/app/modules/utils/html_content_utils.dart';

void main() {
  group('HtmlContentUtils - Comprehensive Tests', () {
    group('Basic Functionality', () {
      test('prepareForEditing should clean style attributes', () {
        const htmlWithStyles =
            '<p style="color: red; font-size: 14px;">Texto con estilos</p>';
        const expected = '<p>Texto con estilos</p>';

        final result = HtmlContentUtils.prepareForEditing(htmlWithStyles);

        expect(result, equals(expected));
      });

      test('prepareForEditing should handle empty content', () {
        const emptyHtml = '';

        final result = HtmlContentUtils.prepareForEditing(emptyHtml);

        expect(result, equals(''));
      });

      test('prepareForEditing should handle empty paragraphs', () {
        const emptyParagraph = '<p></p>';

        final result = HtmlContentUtils.prepareForEditing(emptyParagraph);

        expect(result, equals(''));
      });

      test('formatForDisplay should return placeholder for empty content', () {
        const emptyContent = '';
        const expected = 'Agrega las directrices para realizar la actividad';

        final result = HtmlContentUtils.formatForDisplay(emptyContent);

        expect(result, equals(expected));
      });

      test('isHtmlContent should detect HTML tags', () {
        const htmlContent = '<p>Texto con HTML</p>';
        const plainText = 'Texto sin HTML';

        expect(HtmlContentUtils.isHtmlContent(htmlContent), isTrue);
        expect(HtmlContentUtils.isHtmlContent(plainText), isFalse);
        expect(HtmlContentUtils.isHtmlContent(''), isFalse);
      });

      test('ensureHtmlFormat should convert plain text to HTML', () {
        const plainText = 'Texto sin formato\nSegunda línea';
        const expected = '<p>Texto sin formato<br>Segunda línea</p>';

        final result = HtmlContentUtils.ensureHtmlFormat(plainText);

        expect(result, equals(expected));
      });

      test('ensureHtmlFormat should preserve existing HTML', () {
        const htmlContent = '<p>Ya es HTML</p>';

        final result = HtmlContentUtils.ensureHtmlFormat(htmlContent);

        expect(result, equals(htmlContent));
      });
    });

    group('Quote Handling - Bug Fix Tests', () {
      test('should handle normal quotes correctly', () {
        const content = '<p>Texto con "comillas normales" aquí</p>';

        final storage = HtmlContentUtils.prepareForStorage(content);
        final display = HtmlContentUtils.formatForDisplay(storage);
        final editing = HtmlContentUtils.prepareForEditing(display);

        expect(storage, equals(content));
        expect(display, equals(content));
        expect(editing, equals('<p>Texto con "comillas normales" aquí</p>'));
      });

      test('should fix quotes replaced by backslashes (main bug)', () {
        // Este es el bug principal reportado por el usuario
        const problematicContent = r'<p>Texto con \comillas\ aquí</p>';
        const expected = '<p>Texto con "comillas" aquí</p>';

        final result = HtmlContentUtils.prepareForStorage(problematicContent);

        expect(result, equals(expected));
      });

      test('should handle quotes at the end correctly', () {
        const content = r'<p>Texto que termina con \comilla final\</p>';
        const expected = '<p>Texto que termina con "comilla final"</p>';

        final result = HtmlContentUtils.prepareForStorage(content);

        expect(result, equals(expected));
      });

      test('should handle escaped quotes from editor', () {
        const escapedContent =
            r'<p>Texto con \"comillas escapadas\" del editor</p>';
        const expected = '<p>Texto con "comillas escapadas" del editor</p>';

        final result = HtmlContentUtils.prepareForStorage(escapedContent);

        expect(result, equals(expected));
      });

      test('should normalize duplicated backslashes', () {
        const duplicatedSlashes =
            r'<p>Contenido con \\ backslashes duplicados</p>';
        const expected = r'<p>Contenido con \ backslashes duplicados</p>';

        final result = HtmlContentUtils.prepareForStorage(duplicatedSlashes);

        expect(result, equals(expected));
      });

      test('should remove backslashes at end of content', () {
        const contentWithFinalBackslash = r'<p>Texto que termina mal\</p>';
        const expected = '<p>Texto que termina mal</p>';

        final result =
            HtmlContentUtils.prepareForStorage(contentWithFinalBackslash);

        expect(result, equals(expected));
      });
    });

    group('Round-trip Tests - Stability', () {
      test('normal content should remain stable through multiple round-trips',
          () {
        const originalContent =
            '<p><strong>Texto importante</strong> con formato</p>';

        String content = originalContent;
        for (int i = 0; i < 3; i++) {
          content = HtmlContentUtils.prepareForStorage(content);
          content = HtmlContentUtils.formatForDisplay(content);
          content = HtmlContentUtils.prepareForEditing(content);
        }

        // El contenido debe ser estable (solo puede perder estilos en prepareForEditing)
        expect(content,
            equals('<p><strong>Texto importante</strong> con formato</p>'));
      });

      test('quotes should remain stable through round-trips', () {
        const originalContent =
            '<p>Texto con "comillas importantes" para probar</p>';

        String content = originalContent;
        for (int i = 0; i < 3; i++) {
          content = HtmlContentUtils.prepareForStorage(content);
          content = HtmlContentUtils.formatForDisplay(content);
          content = HtmlContentUtils.prepareForEditing(content);
        }

        expect(content, equals(originalContent));
      });

      test('should handle editor quote escaping in round-trips', () {
        // Simular el comportamiento del editor HTML que escapa comillas
        String content = '<p>Texto con "comillas" aquí</p>';

        for (int i = 0; i < 3; i++) {
          // Simular escape del editor
          content = content.replaceAll('"', r'\"');

          // Procesar normalmente
          content = HtmlContentUtils.prepareForStorage(content);
          content = HtmlContentUtils.formatForDisplay(content);
          content = HtmlContentUtils.prepareForEditing(content);
        }

        expect(content, equals('<p>Texto con "comillas" aquí</p>'));
      });

      test('should handle problematic editor behavior (quotes → backslashes)',
          () {
        // Simular el problema específico donde el editor convierte comillas en backslashes
        String content = '<p>Texto con "comillas" aquí</p>';

        for (int i = 0; i < 3; i++) {
          // Simular el problema: editor convierte " en \
          content = content.replaceAll('"', r'\');

          // Procesar - nuestra corrección debe arreglar esto
          content = HtmlContentUtils.prepareForStorage(content);
          content = HtmlContentUtils.formatForDisplay(content);
          content = HtmlContentUtils.prepareForEditing(content);
        }

        expect(content, equals('<p>Texto con "comillas" aquí</p>'));
      });
    });

    group('Unicode and Special Characters', () {
      test('should decode Unicode escapes correctly', () {
        const unicodeContent =
            r'Descripción\u003Cdiv>\u003Cfont color=\#f44336\>Texto\u003C/font>\u003C/div>';

        final result = HtmlContentUtils.prepareForStorage(unicodeContent);

        expect(result, contains('<div>'));
        expect(result, contains('<font'));
        expect(result, contains('color=#f44336'));
        expect(result, isNot(contains(r'\u003C')));
        expect(result, isNot(contains(r'\#')));
      });

      test('should handle mixed escapes and special characters', () {
        const mixedContent = r'<p>Texto \"con\" \\varios\\ escapes\</p>';
        const expected = '<p>Texto "con" \\varios escapes</p>';

        final result = HtmlContentUtils.prepareForStorage(mixedContent);

        expect(result, equals(expected));
      });
    });

    group('Edge Cases', () {
      test('should preserve intentional backslashes in context', () {
        // Backslashes que NO deben ser interpretados como comillas reemplazadas
        const content = r'<p>Ruta: C:\Program Files\App y texto normal</p>';
        const expected = r'<p>Ruta: C:\Program Files\App y texto normal</p>';

        final result = HtmlContentUtils.prepareForStorage(content);

        expect(result, equals(expected));
      });

      test('should handle complex HTML with attributes', () {
        const complexHtml =
            r'<span title=\"Título con comillas\">Contenido</span>';
        const expected = '<span title="Título con comillas">Contenido</span>';

        final result = HtmlContentUtils.prepareForStorage(complexHtml);

        expect(result, equals(expected));
      });

      test('should handle empty and whitespace-only content', () {
        expect(HtmlContentUtils.prepareForStorage(''), equals(''));
        expect(HtmlContentUtils.prepareForStorage('   '), equals(''));
        expect(HtmlContentUtils.prepareForStorage('\n\t  \n'), equals(''));
      });
    });

    group('Style Handling', () {
      test('prepareForEditing should remove styles but preserve content', () {
        const styledContent =
            '<p style="color: blue; font-weight: bold;">Texto azul</p>';
        const expected = '<p>Texto azul</p>';

        final result = HtmlContentUtils.prepareForEditing(styledContent);

        expect(result, equals(expected));
      });

      test('formatForDisplay should preserve all styles', () {
        const styledContent =
            '<p style="color: blue; font-weight: bold;">Texto azul</p>';

        final result = HtmlContentUtils.formatForDisplay(styledContent);

        expect(result, equals(styledContent));
      });

      test('round-trip with styles should be predictable', () {
        const originalContent = '<p style="color: red;">Texto con estilo</p>';

        // Para edición (elimina estilos)
        final forEditing = HtmlContentUtils.prepareForEditing(originalContent);
        expect(forEditing, equals('<p>Texto con estilo</p>'));

        // Para almacenamiento (preserva formato)
        final forStorage = HtmlContentUtils.prepareForStorage(forEditing);
        expect(forStorage, equals('<p>Texto con estilo</p>'));

        // Para display (preserva contenido)
        final forDisplay = HtmlContentUtils.formatForDisplay(forStorage);
        expect(forDisplay, equals('<p>Texto con estilo</p>'));
      });
    });

    group('NUEVO: Problema de alineación de texto', () {
      test('should preserve text-align in center', () {
        const htmlWithAlignment =
            '<p style="text-align: center;">Texto centrado</p>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithAlignment);

        expect(forEditing, contains('text-align: center'));
        expect(forEditing,
            equals('<p style="text-align: center">Texto centrado</p>'));
      });

      test('should preserve text-align in right', () {
        const htmlWithAlignment =
            '<p style="text-align: right;">Texto a la derecha</p>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithAlignment);

        expect(forEditing, contains('text-align: right'));
      });

      test('should preserve text-align in justify', () {
        const htmlWithAlignment =
            '<p style="text-align: justify;">Texto justificado</p>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithAlignment);

        expect(forEditing, contains('text-align: justify'));
      });

      test('should preserve text-align in div containers', () {
        const htmlWithAlignment =
            '<div style="text-align: center;"><p>Párrafo centrado</p></div>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithAlignment);

        expect(forEditing, contains('text-align: center'));
        expect(forEditing, contains('<div style="text-align: center">'));
      });

      test('should preserve legacy align attribute', () {
        const htmlWithAlign = '<p align="center">Texto con align legacy</p>';

        final forEditing = HtmlContentUtils.prepareForEditing(htmlWithAlign);

        expect(forEditing,
            equals(htmlWithAlign)); // Debe mantenerse exactamente igual
      });

      test('should remove problematic styles but keep text-align', () {
        const htmlWithMixedStyles =
            '<p style="color: red; text-align: center; font-size: 20px;">Texto</p>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithMixedStyles);

        expect(forEditing, contains('text-align: center'));
        expect(forEditing, isNot(contains('color: red')));
        expect(forEditing, isNot(contains('font-size: 20px')));
        expect(forEditing, equals('<p style="text-align: center">Texto</p>'));
      });

      test('should handle alignment round-trip correctly', () {
        const originalContent =
            '<p style="text-align: center;">Contenido centrado</p>';

        // Flujo completo: Storage → Display → Editing → Storage
        final afterStorage =
            HtmlContentUtils.prepareForStorage(originalContent);
        final forDisplay = HtmlContentUtils.formatForDisplay(afterStorage);
        final forEditing = HtmlContentUtils.prepareForEditing(forDisplay);
        final finalStorage = HtmlContentUtils.prepareForStorage(forEditing);

        expect(afterStorage, contains('text-align: center'));
        expect(forDisplay, contains('text-align: center'));
        expect(forEditing, contains('text-align: center'));
        expect(finalStorage, contains('text-align: center'));
      });
    });

    group('VERIFICADO: Enlaces y URLs', () {
      test('should preserve links with href', () {
        const htmlWithLink =
            '<p>Visita <a href="https://example.com">este enlace</a> aquí</p>';

        final forEditing = HtmlContentUtils.prepareForEditing(htmlWithLink);

        expect(forEditing, contains('href="https://example.com"'));
        expect(forEditing, contains('<a '));
        expect(forEditing, equals(htmlWithLink));
      });

      test('should preserve link attributes', () {
        const htmlWithLinkAttrs =
            '<a href="https://test.com" target="_blank" rel="noopener">Enlace</a>';

        final forEditing =
            HtmlContentUtils.prepareForEditing(htmlWithLinkAttrs);

        expect(forEditing, contains('href="https://test.com"'));
        expect(forEditing, contains('target="_blank"'));
        expect(forEditing, contains('rel="noopener"'));
      });

      test('should handle different link types', () {
        const linkTypes = [
          '<a href="mailto:test@example.com">Email</a>',
          '<a href="tel:+1234567890">Teléfono</a>',
          '<a href="https://example.com">Web</a>',
          '<a href="#section">Ancla</a>',
        ];

        for (String linkHtml in linkTypes) {
          final result = HtmlContentUtils.prepareForEditing(linkHtml);
          expect(result, equals(linkHtml));
          expect(result, contains('href='));
        }
      });

      test('should preserve links in round-trip', () {
        const originalLink =
            '<p>Enlace: <a href="https://test.com">Mi sitio</a></p>';

        // Múltiples round-trips
        String current = originalLink;
        for (int i = 0; i < 3; i++) {
          current = HtmlContentUtils.prepareForStorage(current);
          current = HtmlContentUtils.formatForDisplay(current);
          current = HtmlContentUtils.prepareForEditing(current);
        }

        expect(current, equals(originalLink));
        expect(current, contains('href="https://test.com"'));
      });

      test('should remove problematic styles from links but keep href', () {
        const linkWithStyles =
            '<a href="https://test.com" style="color: blue; text-decoration: underline;">Enlace</a>';

        final forEditing = HtmlContentUtils.prepareForEditing(linkWithStyles);

        expect(forEditing, contains('href="https://test.com"'));
        expect(forEditing, isNot(contains('style=')));
        expect(forEditing, equals('<a href="https://test.com">Enlace</a>'));
      });
    });

    group('Round-trip stability tests', () {
      test('should maintain stability across multiple transformations', () {
        const complexContent =
            '''<div style="text-align: center;"><p>Párrafo centrado con <strong>negrita</strong></p><p>Enlace: <a href="https://example.com">Mi sitio</a></p><p>Texto con "comillas importantes" aquí</p></div>''';

        String current = complexContent;
        String previous = '';

        // Verificar que después de algunos rounds se estabiliza
        for (int i = 0; i < 5; i++) {
          previous = current;
          current = HtmlContentUtils.prepareForStorage(current);
          current = HtmlContentUtils.formatForDisplay(current);
          current = HtmlContentUtils.prepareForEditing(current);
        }

        // Después de varios rounds, el contenido debe ser estable
        expect(current, equals(previous));
        expect(current, contains('text-align: center'));
        expect(current, contains('href="https://example.com"'));
        expect(current, contains('"comillas importantes"'));
      });
    });
  });
}
