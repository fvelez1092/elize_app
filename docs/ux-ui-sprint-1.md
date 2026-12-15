# Elize · temas e interfaces del primer sprint

## Implementación

- Tema claro: portada oliva `#C8BF83` → naranja oficial `#E97006`, marca de agua y logotipo blanco. Panel crema `#F7F7ED` con esquinas superiores de 36 puntos. Formularios de acceso sobre crema.
- Tema oscuro: fondo negro cálido `#16150F`, superficies `#221F17`, contornos `#3A362B`, texto `#F7F7ED` y texto secundario `#B9B3A1`. Logotipo blanco limpio y centrado. Acento superior oliva → naranja; campos de 12 puntos y botones de 14. Sin degradado naranja → negro.
- Color secundario de marca: oliva `#C8BF83`. Los colores de error y éxito siguen siendo semánticos. El foco del campo tiene borde naranja y halo discreto; la contraseña ofrece Mostrar/Ocultar.
- Roboto Light (300) y Roboto Bold (700), empaquetadas localmente. Títulos en Bold; cuerpo en Light. El sistema sigue respetando el escalado del texto.
- Logotipos originales blanco y negro, con transparencia y proporciones originales. Los márgenes transparentes se recortan en el layout; no se altera la imagen.
- Selector de luna/sol en acceso y cabeceras compartidas, con etiqueta accesible y objetivo táctil mínimo de 48 puntos.
- Preferencia persistida en el contenedor `elize_appearance`, separado de los datos que se borran al cerrar sesión.
- Fondos globales y 44 fondos explícitos de Scaffold adaptados; tarjetas, campos, botones, perfiles y encabezados comunes utilizan los nuevos tokens. Los lectores existentes de `Get.theme` registran una dependencia del tema para actualizar también los widgets constantes.
- Barra inferior flotante en dashboard y aula. Conserva destinos, permisos y callbacks existentes. Muestra etiquetas y puede ocultarse tras 4 segundos; reaparece al interactuar o pulsar el control persistente. Permanece visible con navegación accesible o animaciones reducidas. Su espacio se conserva para no desplazar el contenido.

Los mocks PDF fueron referencias de dirección visual. Las pantallas reales mantienen datos, acciones y condiciones del proyecto; no se han agregado cifras ficticias a los módulos.

## Organización técnica

- `lib/app/themes/elize_theme.dart`: paleta, tipografía, componentes Material y `ElizeSurfaces`.
- `lib/app/themes/light_theme.dart` y `dark_theme.dart`: configuración de cada tema. `ColorsApp` se conserva para compatibilidad.
- `lib/app/themes/theme_controller.dart`: cambio y persistencia.
- `lib/app/modules/widgets/elize_surface.dart`: fondo y superficies translúcidas. El desenfoque está limitado a superficies pequeñas para evitar filtros en cada fila de listas.
- `theme_toggle_button.dart`, `elize_navigation.dart`, `logo_widget.dart`: controles y marca compartidos.
- `elize_access_pattern.dart`: portada Light, estructura adaptable de acceso/recuperación para ambos temas y nota informativa.

Durante este sprint se conservan usos históricos de `ColorScheme.onPrimary` y `primaryContainer` como tinta, y de `onInverseSurface` como relleno. En nuevas pantallas usar `onSurface`, la paleta semántica y `ElizeSurfaces`; migrar esas convenciones antiguas en un cambio separado con revisión de contraste.

## Comprobaciones realizadas

- Compilación y renderizado de widgets del acceso en ambos temas, con fuentes e imágenes reales.
- Cambio Light → Dark conservando usuario y contraseña escritos.
- Persistencia de la elección y recuperación desde almacenamiento de validación aislado.
- Acceso en un viewport pequeño de 320 × 568 con texto al 160 %, sin desbordamiento.
- Ocultación y recuperación de navegación; visibilidad permanente con navegación accesible.
- Análisis estático sin errores. El proyecto conserva avisos de controladores, módulos y código anterior fuera de esta implementación.

La validación anterior no sustituye una sesión autenticada con cada perfil ni una revisión de rendimiento en un dispositivo físico.

## Revisión UX: mejoras propuestas para el siguiente sprint

Son hipótesis basadas en la inspección del código y las pantallas, no resultados de un estudio con usuarios.

| Prioridad | Observación | Mejora propuesta | Cómo validarla |
| --- | --- | --- | --- |
| Alta | La navegación ahora se oculta por inactividad, aunque las familias pueden necesitar tiempo para reconocer los módulos. | Comparar ocultación por desplazamiento con el tiempo fijo actual. Mantener siempre el control de recuperación y las etiquetas. | Pedir a representantes y docentes localizar Aula y Comunicaciones desde Inicio; registrar dudas y tiempo. |
| Alta | El acceso ya evita el salto forzado al fondo y ofrece Siguiente/Entrar. | Verificar el desplazamiento al enfocar con teclados reales y gestores de contraseñas. | Completar y corregir credenciales en pantallas pequeñas y con texto ampliado. |
| Alta | Inicio reúne panel de estudiante, periodo, deuda y actividades, con varias prioridades simultáneas. | Dar mayor jerarquía a actividades que vencen hoy, pendientes sin leer y contexto del estudiante. | Ver si una familia identifica la próxima tarea y el estudiante activo en pocos segundos. |
| Alta | Algunas vistas establecen cuerpos o metadatos de 10–12 puntos según la altura del teléfono. | Sustituir gradualmente esos tamaños por una escala mínima legible y permitir crecimiento vertical. | Revisar cada perfil a 320 puntos de ancho y con texto al 150–200 %, sin recortes. |
| Media | Comunicaciones dispone de estados, categorías, tipos, prioridad y archivos. | Mostrar primero accesos rápidos “Sin leer” y “Recientes”; conservar los demás filtros en un panel con resumen de selección. | Comparar búsqueda de un aviso reciente y de uno antiguo entre ambas estructuras. |
| Media | Hay pantallas de cambiar contraseña cuyo título mezcla recuperación y cambio. | Distinguir “Restablecer acceso” de “Cambiar contraseña”, con instrucciones acordes a cada recorrido. | Solicitar a alguien recuperar su acceso y a otra persona cambiar su contraseña desde la sesión. |
| Media | Los módulos manejan mensajes vacíos, carga y errores con tratamientos diversos. | Unificar texto, iconografía y acción de recuperación. Distinguir claramente “sin datos” de “no se pudo cargar”. | Simular conexión lenta, error y listado vacío, verificando que se entiende qué hacer. |

Antes de cerrar el sprint visual, revisar con una cuenta real de representante, estudiante y personal: formularios extensos, adjuntos, filtros, tablas académicas y pagos. Para el rendimiento del vidrio, medir desplazamiento en un dispositivo de gama media y reducir desenfoque si introduce pausas.

## Ajuste a las referencias de acceso

Las referencias visuales no introducen biometría, activación de cuentas, controles de permanencia de sesión ni certificaciones. Se conservan los servicios actuales de inicio de sesión y contraseña temporal; el acceso Light abre el formulario con Ingresar. La preferencia de tema se guarda manualmente: no se afirma que siga al sistema operativo.

Durante la validación se corrigieron importaciones obsoletas de `global/personal` hacia la carpeta existente `personal`, sin cambiar sus controladores ni callbacks.
