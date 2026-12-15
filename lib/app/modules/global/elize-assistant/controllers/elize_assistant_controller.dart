import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/services/elize_assistant_service.dart';
import 'package:get/get.dart';

class ElizeAssistantMessage {
  const ElizeAssistantMessage({
    required this.text,
    required this.fromUser,
    this.missing = const [],
  });

  final String text;
  final bool fromUser;
  final List<String> missing;
}

class ElizeAssistantController extends GetxController {
  ElizeAssistantController({required this.service});

  final ElizeAssistantService service;
  final messages = <ElizeAssistantMessage>[].obs;
  final isLoading = false.obs;

  String get studentLabel {
    final memory = GlobalMemory.to;
    final dashboard = Get.find<DashboardController>();
    if (memory.isPersonal) return 'Consulta general';
    final student = dashboard.representativeSelected;
    if (student == null) return 'Selecciona un estudiante';
    final course = student.cursoParalelo?.trim();
    return course == null || course.isEmpty
        ? student.estudiante
        : '${student.estudiante} · $course';
  }

  Future<void> ask(String question) async {
    final text = question.trim();
    if (text.isEmpty || isLoading.value) return;

    messages.add(ElizeAssistantMessage(text: text, fromUser: true));
    isLoading.value = true;
    try {
      final dashboard = Get.find<DashboardController>();
      final memory = GlobalMemory.to;
      final context = _buildContext(dashboard, memory);
      final reply = await service.ask(
        message: text,
        token: dashboard.modules.token,
        context: context,
      );
      messages.add(ElizeAssistantMessage(
        text: reply.text,
        fromUser: false,
        missing: reply.missing,
      ));
    } on ElizeAssistantException catch (error) {
      messages.add(ElizeAssistantMessage(text: error.message, fromUser: false));
    } catch (_) {
      messages.add(const ElizeAssistantMessage(
        text:
            'El servicio de Elize no está disponible por ahora. Inténtalo más tarde.',
        fromUser: false,
      ));
    } finally {
      isLoading.value = false;
    }
  }

  Map<String, dynamic>? _buildContext(
    DashboardController dashboard,
    GlobalMemory memory,
  ) {
    // The integration contract supports student and representative profiles.
    // Personal accounts can use the general chat by omitting context.
    if (memory.isPersonal) return null;

    final selectedStudentId =
        dashboard.representativeSelected?.idpersonaEstudiante;
    final studentId = selectedStudentId != null && selectedStudentId > 0
        ? selectedStudentId
        : dashboard.modules.idpersonaEstudiante;

    return {
      'perfil': memory.isStudent ? 'estudiante' : 'representante',
      if (studentId > 0) 'idpersona_estudiante': studentId,
      if (dashboard.representativeSelected != null) ...{
        'idperiodo': dashboard.representativeSelected!.idperiodo,
        'periodo': dashboard.representativeSelected!.periodo,
        'idmatricula': dashboard.representativeSelected!.idmatricula,
        'idcurso_paralelo': dashboard.representativeSelected!.idcursoparalelo,
      },
    };
  }
}
