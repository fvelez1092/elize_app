# Documentación de endpoints usados por la app Elize

Inventario elaborado desde los `GetConnect` providers y modelos de `lib/app/data`. Describe lo que el cliente envía y lo que intenta leer de las respuestas. No es un contrato oficial del servidor: validar con respuestas reales/OpenAPI antes de implementar el BFF.

## Convenciones

- Las rutas se concatenan con la URL configurada en `GlobalMemory.to.apiUrl` (testing o producción) y, en los módulos que usan prefijo, con una ruta base por perfil.
- La mayoría de operaciones autenticadas envía `x-access-token: <token>`. `GET /usuarios/datos` usa `authorization: bearer <token>`. El login no envía token.
- Los query params aparecen abajo con la misma capitalización y nombres que construye el cliente. Conviene URL-encodear `dato`, fechas y cualquier texto.
- Muchas respuestas tienen envoltura `{ ok, exit?, observacion, datos, ver_notas? }`. El tipo de `datos` cambia por endpoint. En este documento, “respuesta tipada” indica el modelo Dart que la app usa; no garantiza que el backend siempre entregue esos campos.
- Los nombres “actividad/tarea” son los nombres usados por el código; algunos métodos Dart tienen errores tipográficos históricos (`Activitie`, `Resourse`).

## Endpoints prioritarios para consultas de IA

Estos endpoints ya contienen datos útiles para preguntas sobre pendientes escolares:

| Propósito | Método y ruta | Parámetros | Respuesta usada por la app |
|---|---|---|---|
| Resumen principal | `GET /principal` (estudiante: `/estudiante/principal`) | `idpersona_estudiante` | `TotalHomeResponseModel`; `datos[]` tiene deuda pendiente y contador `tareas_pendientes` (`TotalHome`). |
| Tareas/actividades pendientes | `GET /aula/mostrar-actividades-pendientes` (estudiante: `/estudiante/aula/mostrar-actividades-pendientes`) | `idpersona_estudiante` | `ActivitiePendingResponseModel`; envoltura `ok`, `observacion`, `datos[]`, `ver_notas`. |
| Lista/búsqueda de tareas | `GET /aula/mostrar-tareas` (estudiante: `/estudiante/aula/mostrar-tareas`) | `idpersona_estudiante`, `dato` (búsqueda), `pagina`, `tipo`, `idclase` opcional/vacío | `ActivitieResponse`; `datos[]` contiene `detalleActividad`, `detalleEntrega`, `detalleCalificacion` y `detalleMesaTrabajo`. |
| Actividades por clase | `GET /aula/mostrar-actividades` (estudiante: `/estudiante/aula/mostrar-actividades`) | `idpersona_estudiante`, `idclase`, `dato`, `pagina`, `tipo` | `ActivitieResponse` con la misma estructura de actividad. |
| Resumen de aula/clase | `GET /aula/resumen-clase` (estudiante: `/estudiante/aula/resumen-clase`) | `idpersona_estudiante`, `idclase` | `ClassRoomResumeResponseModel`; `datos[]`: `detalleClase`, resumen de `tareas` y `actividades` (activas, finalizanHoy, retraso, correcciones). |
| Recursos de clase | `GET /aula/mostrar-recursos` (estudiante: `/estudiante/aula/mostrar-recursos`) | `idpersona_estudiante`, `idclase`, `pagina` (default 1), `dato` (búsqueda, default vacío) | `ResourseResponse`; recursos y adjuntos según `Resource`. |
| Horario | `GET /horarios/resumen` (estudiante: `/estudiante/horarios/resumen`) | `idperiodo`, `idcurso_paralelo`, `idpersona_estudiante` | `ClassScheduleResponseModel`. |
| Calificaciones | `GET /calificaciones/ver-notas` (estudiante: `/estudiante/calificaciones/ver-notas`) | `periodo`, `idpersona_estudiante`, `idmatricula`, `idparcial`, `idmodalidad_detalle`, `tipo` | `NoteResponseModel`; detalle depende de periodo/modalidad. |
| Parciales disponibles | `GET /calificaciones/ver-parciales` (estudiante: `/estudiante/calificaciones/ver-parciales`) | `periodo`, `idpersona_estudiante` | `PartialResponseModel`. |
| Calendario escolar | `GET /calendario/ver-eventos` (estudiante: `/estudiante/calendario/ver-eventos`) | `periodo`, `idpersona_estudiante` | `CalendarResponseModel`. |

### Estructura útil para “tareas pendientes”

En la respuesta detallada de tareas (`ActivitieResponse.datos[]`), la app espera:

- `detalleActividad`: `idactividad`, `nombre`, `idclase`, `clase`, `docente`, `cursoParalelo`, `idparcial`, `parcial`, instrucciones, fechas, indicadores de archivos/comentarios y archivos de instrucciones.
- `detalleEntrega`: incluye `entregar`, `entregado`, `calificar`, `fechaEntrega`, `fechaActual`, `fechaDeberExtendido`, `habilitarDeber` y `habilitarPlazoExtendido`.
- `detalleCalificacion`: incluye `calificable`, `calificado`, `mostrarCalificacion`, `calificacion` y `modoCalificacion`.
- `detalleMesaTrabajo`: incluye marcas de fecha de entrega/comentario/corrección, `comentarioEntregado`, `archivoEntregado`, `correccion`, `comentario` y archivos.
- A nivel respuesta: `ok`, `exit`, `observacion`, `ver_notas`.

El endpoint de pendientes recibe solo `idpersona_estudiante` en el provider actual, aunque el método Dart también recibe `idPeriodo`, `idMatricula` e `idestudiante` y no los agrega a la URL. El BFF debe replicar el comportamiento efectivo o confirmar si el servidor requiere filtros adicionales.

## Inventario por módulo

### Sesión, usuario y perfil (`/usuarios...`)

| Método y ruta | Datos enviados | Respuesta/modelo |
|---|---|---|
| `POST /usuarios/acceder` | JSON `{ cedula, contrasena }`; `contrasena` es SHA-256 calculado por el cliente | `LoginResponse` (admite objeto o primer elemento de lista). |
| `POST /usuarios/salir` | JSON `{ idinstitucion, idpersona, idpersona_estudiante, serie }`; con token | Sin cuerpo de respuesta utilizado (`void`). El código actual selecciona `/usuarios/estudiante` o `/usuarios`; no usa `/usuarios/personal` en este método. |
| `POST /usuarios/recuperar-contrasena` | `{ cedula }` | `LoginResponse`. |
| `POST /usuarios/cambiar_contrasena` | `{ idpersona, contrasena_actual, nueva_contrasena, repita_contrasena, idinstitucion }`; las tres contraseñas son SHA-256 | `LoginResponse`. |
| `POST /usuarios/errores` | `{ proceso, action, message_error }`; con token | Resultado no consumido. |
| `POST /usuarios[/personal|/estudiante|/representante]/sugerencias` | `{ sugerencia, idpersona, idpersona_estudiante, idusuario, idperiodo }`; con token | `LoginResponse`. |
| `GET /usuarios/datos` | Header `authorization: bearer <token>` | `Map` sin modelo tipado. |
| `GET /usuarios[/estudiante|/personal]/perfil` | `idpersona_estudiante`, `idpersona`; con token | `PerfilResponseModel`. Estudiante usa `/usuarios/estudiante`; personal `/usuarios/personal`; representante `/usuarios`. |
| `POST /usuarios[/personal]/perfil` | mismos query params y `perfil.toJson()`; con token | `PerfilResponseModel`. |
| `GET /usuarios[/estudiante|/personal]/mostrar-versiones` | `idpersona_estudiante`, `idrol`; con token | Respuesta de versión (modelo definido en provider). |
| `POST /usuarios/iniciar_modulos` | `body` construido desde selección de módulos; ver `ModulesProvider` | Respuesta de módulos. |

### Representante/estudiante: aula y vida académica

El prefijo cambia según el rol: rutas de representante bajo `/aula`, estudiante bajo `/estudiante/aula`; equivalentes para calendario, calificaciones y horarios.

| Método y ruta | Datos enviados | Respuesta/modelo |
|---|---|---|
| `GET /aula/mostrar-clases` | `idpersona_estudiante` | `ClassRoomResponse`. |
| `GET /aula/mostrar-tareas` | `idpersona_estudiante`, `dato`, `pagina`, `tipo`, `idclase` | `ActivitieResponse`. |
| `GET /aula/mostrar-actividades` | `idpersona_estudiante`, `idclase`, `dato`, `pagina`, `tipo` | `ActivitieResponse`. |
| `GET /aula/mostrar-actividades-pendientes` | `idpersona_estudiante` | `ActivitiePendingResponseModel`. |
| `GET /aula/resumen-clase` | `idpersona_estudiante`, `idclase` | `ClassRoomResumeResponseModel`. |
| `GET /aula/mostrar-recursos` | `idpersona_estudiante`, `idclase`, `pagina`, `dato` | `ResourseResponse`. |
| `POST /aula/actualizar-actividad` | `idpersona_estudiante` en query; multipart: campo `data` JSON (incluye actividad/estudiante y `archivos_anteriores`); archivos repetidos en campo `files` | `RefreshActivitieResponseModel`. |
| `GET /calificaciones/ver-parciales` | `periodo`, `idpersona_estudiante` | `PartialResponseModel`. |
| `GET /calificaciones/ver-notas` | `periodo`, `idpersona_estudiante`, `idmatricula`, `idparcial`, `idmodalidad_detalle`, `tipo` | `NoteResponseModel`. |
| `GET /calificaciones/ver-promedios-preview` (solo representante) | query `idmatricula`, `idparcial`, `idpersona_estudiante`, `idmodalidad_detalle` | `NoteResponseModel`. |
| `GET /calendario/ver-eventos` | `periodo`, `idpersona_estudiante` | `CalendarResponseModel`. |
| `GET /horarios/resumen` | `idperiodo`, `idcurso_paralelo`, `idpersona_estudiante` | `ClassScheduleResponseModel`. |
| `GET /representante/repositorio` (estudiante: `/estudiante/repositorio`) | `idpersona_estudiante` | `InstitutionalRepositoryResponseModel`. |
| `GET /comunicaciones/mis-utiles-escolares` (estudiante: `/estudiante/comunicaciones/mis-utiles-escolares`) | `idperiodo`, `idcurso_paralelo`, `idpersona_estudiante` | `SchoolSuppliesResponseModel`. |

### Comunicaciones

Todos estos providers agregan `x-access-token`, salvo que se indique lo contrario.

| Perfil y método/ruta | Datos enviados | Respuesta/modelo |
|---|---|---|
| Representante `GET /comunicaciones/no-leidas` | `idpersona_estudiante`, `idpersona_representante` | `ComunicationResponse`. |
| Representante `GET /comunicaciones/mostrar` | `idpersona_estudiante`, `idpersona_representante`, `idperiodo`, `pagina`; filtros opcionales `categoria`, `tipo`, `prioridad`, `archivo`, `estado`, `idPersonaValidacion`, `dato` | `ComunicationResponse`. |
| Representante `GET /comunicaciones/ver-detalle-comunicacion` | `idperiodo`, `idpersona_estudiante`, `idpersona_representante`, `idcomunicacion`, opcional `idPersonaValidacion` | `ComunicationResponse`; `datos` contiene comunicación, adjuntos/respuestas. |
| Representante `GET /comunicaciones/todas` | `idpersona_estudiante`, `idpersona_representante`, `pagina`, `dato`, `tipo` | Provider devuelve respuesta del servidor. |
| Representante `POST /comunicaciones/respuesta` | JSON `body` de respuesta (campos preparados en controller) | `ComunicationResponse`. |
| Representante `POST /comunicaciones/registrar` | multipart `form` con datos de comunicación y adjuntos | `ComunicationResponse`. |
| Representante chat `GET /comunicaciones/respuestas...` | URL construida por provider con identificadores de conversación; `query`/token según método | Respuestas de chat. |
| Representante chat `POST /comunicaciones/respuestas` | JSON `body` del mensaje | Respuesta de chat. |
| Estudiante `GET /estudiante/comunicaciones/no-leidas` | `idpersona_estudiante`, `idpersona_representante` | `StudentComunicationResponse`. |
| Estudiante `GET /estudiante/comunicaciones/todas` | `idpersona_estudiante`, `idpersona_representante`, `pagina`, `tipo`, `dato` | `StudentComunicationResponse`. |
| Estudiante `GET /estudiante/comunicaciones/ver-detalle-comunicacion` | `idperiodo`, `idpersona_estudiante`, `idpersona_representante`, `idcomunicacion` | `StudentComunicationResponse`. |
| Personal `GET /personal/comunicacion` | `idperiodo`, `idpersona`, `idinstitucion`, `isPersonal`, `categoria`, `tipo`, `prioridad`, `archivo`, `pagina`, `dato`, `fecha` | `PersonalComunicationResponseModel`. |
| Personal `GET /personal/comunicacion/detalle` | `idEncabezado`, `isPersonal`, `idCategoria`, `idemisor` | `PersonalComunicationResponseModel`. |
| Personal `POST /personal/comunicacion` | multipart `data` JSON: `idTipo`, `personas`, `idPrioridad`, `asunto`, `detalle`, `respuesta`, `isPersonal`, `fechaCaducidad`; adjuntos en `files` | `PersonalComunicationResponseModel`. |
| Personal `POST /personal/comunicacion/respuestas` | JSON `body` (contiene periodo, comunicación y contenido; campos concretos en `sendResponseComunication`) | `PersonalComunicationResponseModel`. |
| Personal `GET /personal/comunicacion/chats-individuales` | query `idEmisor`, `idperiodo`, `idPersonaEstudiante` | Modelos de chats individuales. |
| Personal `GET /personal/comunicacion/respuestas` | query `idComunicacion`, `idPersonaEstudiante`, `idPersona`, `idEmisor` (los campos se agregan según variante) | `ChatIndividualResponse` o `IndividualChatResponseModel`. |
| Receptores `GET /personal/comunicacion/receptores` | `idperiodo`, `idpersona`, `idinstitucion`, `isPersonal` | Lista de receptores. |
| Receptores representante `GET /comunicaciones/personal` | `idperiodo`, `idinstitucion`, `idpersona_representante`, `idpersona_estudiante` | Lista de receptores personal. |
| Filtros personal `GET /personal/comunicacion/filtros` | `idinstitucion` | Modelo de filtros. |
| Filtros representante `GET /comunicaciones/.../filtros` | URL incluye filtros según `RepresentativeFilterComunicationProvider` | Modelo de filtros. |

### Personal educativo: aula, notas y asistencia

Todas las rutas de este apartado usan `/personal/...` y `x-access-token`.

| Método/ruta | Datos enviados | Respuesta/modelo |
|---|---|---|
| `GET /personal/principal` | `idParcial` | `HomePersonalResponseModel`. |
| `GET /personal/varios` | `idParcial` opcional | `PartialCurseResponseModel`. |
| `GET /personal/aula/resumen` | `idclase`, `idparcial`, `idcursoparalelo` | `PersonalSubjectResponseModel` (provider de asignaturas). |
| `GET /personal/aula/actividades` | `idclase`, `idparcial`, `idcursoparalelo`, `search=edit 2` | `ActivityResponseModel`. |
| `POST/PUT /personal/aula/actividades` | multipart: campo `data` JSON, opcional archivo de instrucciones en `files`; PUT cuando hay `id`, POST al crear | `ActivityResponseModel`. |
| `DELETE /personal/aula/actividades` | `id` de actividad | `ActivityResponseModel`. |
| `GET /personal/aula/recursos` | `idclase`, `idparcial`, `idcursoparalelo`, `search=edit 2` | `PersonalResourceResponseModel`. |
| `POST/PUT /personal/aula/recursos` | multipart: `data` JSON, archivos nuevos y `archivosAnteriores`; PUT cuando hay `id` | `PersonalResourceResponseModel`. |
| `DELETE /personal/aula/recursos` | `id` de recurso | `PersonalResourceResponseModel`. |
| `GET /personal/aula/actividades/estudiantes` | `idperiodo`, `idcursoparalelo` | `StudentPickResponseModel`. |
| `GET /personal/aula/calificaciones` | `idactividad`, `idcursoparalelo` | `QualificationResponseModel`. |
| `POST /personal/aula/calificaciones` | JSON `{ idactividad, notas }`; `notas` lo arma el controller | `QualificationResponseModel`. |
| `GET /personal/aula/asistencias` | `idclase`, `idparcial`, `idcursoparalelo` | `InitialAttendanceResponseModel`. |
| `GET /personal/aula/asistencias/diarias` | `idclase`, `idparcial`, `idcursoparalelo`, `fecha`, `idHora` | `DailyAttendanceResponseModel`. |
| `POST /personal/aula/asistencias/diarias` | JSON `{ idclase, idparcial, idcursoparalelo, fecha, idHora, asistencias, idtipo_asistencia, estado }` (ver método/controller para campos efectivos) | `DailyAttendanceResponseModel`. |
| `PUT /personal/aula/asistencias/diarias` | JSON con lista `asistencias` y los identificadores de clase/parcial/curso/fecha/`idDia` | `DailyAttendanceResponseModel`. |

### Pagos y cartera del representante

Base `/billetera`, autenticación `x-access-token` y `idpersona_estudiante` en query:

| Método y ruta | Respuesta/modelo |
|---|---|
| `GET /billetera/mostrar-bancos` | `BankResponseModel`. |
| `GET /billetera/mostrar-deudas` | `CollectingResponseModel`. |
| `GET /billetera/mostrar-movimientos` | `MadePaymentsResponseModel`. |
| `GET /billetera/mostrar-tipos-pagos` | `PaymentTypeResponseModel`. |
| `GET /billetera/mostrar-cartera-vencida` | `ExpiredWalletResponseModel`. |
| `GET /billetera/mostrar-pago-total` | `ExpiredWalletResponseModel`. |
| `POST /billetera/actualizar-movimiento` | multipart con `idCliente`, `total`, `productos` JSON, datos de pago/descuento y archivo `archivos`; `idpersona_estudiante` en query | `RefreshActivitieResponseModel`. |

### Justificaciones

Base `/justificaciones`, representante, `x-access-token`:

| Método y ruta | Datos enviados | Respuesta/modelo |
|---|---|---|
| `GET /justificaciones` | `idperiodo`, `idcursoparalelo`, `idparcial`, `idmatricula`, `idpersona_estudiante` | `JustificationsResponseModel`. |
| `GET /justificaciones/parciales` | `idperiodo`, `idcursoparalelo`, `idmatricula`, `idpersona_estudiante` | `ParcialesResponseModel`. |
| `POST /justificaciones/actualizar` | `idpersona_estudiante` en query; multipart con `idcursoparalelo`, `idparcial`, `idmatricula`, `lista` JSON y archivos opcionales `archivos` | `JustificationsResponseModel`. |

## Rutas adicionales en providers

El código también declara estos endpoints, que conviene cubrir si el BFF va a sustituir toda la API y no solo consultas de IA:

- `GET /representante/repositorio`, `/estudiante/repositorio` (repositorio institucional).
- `GET /aula/actualizar-actividad` como prefijo de la ruta de envío de entrega; el método actual hace `POST` multipart.
- `GET /comunicaciones/mis-utiles-escolares` y la variante estudiante.
- Rutas de perfil del personal/estudiante, receptores/filtros de comunicaciones y conversaciones individuales; consultar tablas anteriores y providers nombrados.

## Recomendación de diseño para el backend intermedio con IA

1. Crear rutas de negocio estables, por ejemplo `GET /v1/students/{studentId}/tasks?status=pending`, `GET /v1/students/{studentId}/dashboard` y `GET /v1/students/{studentId}/grades`.
2. El BFF autentica al usuario, valida que tenga acceso al estudiante solicitado y obtiene el token del servicio Elize de forma segura. No confiar en un `studentId` que venga solo del prompt.
3. Normalizar respuestas inconsistentes del origen: listas ausentes o `false`, fechas, estados de tarea y nombres de campos; responder siempre JSON estable con `items`, `total` y `asOf`.
4. Para la IA, exponer funciones acotadas de solo lectura (tareas pendientes, vencimientos, notas, deuda), devolver solo campos necesarios y evitar enviar contraseñas, tokens, archivos o datos personales sin necesidad.
5. Registrar trazas con IDs de correlación y errores saneados; nunca guardar headers de autenticación ni cuerpos con credenciales.

## Archivos fuente principales

- Rutas y URLs: `lib/app/helpers/api_constants.dart`.
- URL activa por entorno/rol: `lib/app/data/global_memory.dart`.
- Tareas y actividades: `lib/app/data/providers/representative/task_provider.dart`, `activitie_pending_provider.dart`, `activitie_provider.dart` y modelos `activitie*_response_model.dart`.
- Pagos, comunicaciones, personal y demás módulos: archivos bajo `lib/app/data/providers/`.

