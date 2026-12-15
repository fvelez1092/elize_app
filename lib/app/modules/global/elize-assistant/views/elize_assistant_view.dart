import 'package:elize/app/themes/elize_theme.dart';
import 'package:elize/app/modules/global/elize-assistant/controllers/elize_assistant_controller.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Chat page for the Elize school assistant.
class ElizeAssistantView extends StatefulWidget {
  const ElizeAssistantView({super.key, this.onExit});

  final VoidCallback? onExit;

  @override
  State<ElizeAssistantView> createState() => _ElizeAssistantViewState();
}

class _ElizeAssistantViewState extends State<ElizeAssistantView> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _assistantController = Get.find<ElizeAssistantController>();

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _ask(String question) async {
    if (question.trim().isEmpty || _assistantController.isLoading.value) return;
    _input.clear();
    final request = _assistantController.ask(question);
    _scrollToLatest();
    await request;
    _scrollToLatest();
  }

  void _scrollToLatest() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = dark ? ElizePalette.cream : const Color(0xFF382316);
    final subdued = dark ? const Color(0xFFD8C5B3) : const Color(0xFF76604F);
    final edge =
        dark ? Colors.white.withValues(alpha: .24) : const Color(0xFFBDA58E);
    return Scaffold(
      backgroundColor: Colors.transparent,
      // Dashboard already reserves the status-bar area for its main app bar.
      // Avoid applying that inset a second time inside the assistant page.
      body: SafeArea(
        top: false,
        child: Column(children: [
          _assistantContextRow(fg),
          Expanded(
            child: Obx(() => _assistantController.messages.isEmpty
                ? _welcome(context, fg, subdued, edge)
                : _messages(fg, subdued, edge, dark)),
          ),
          _composer(fg, subdued, edge),
        ]),
      ),
    );
  }

  Widget _assistantContextRow(Color fg) => Padding(
        padding: const EdgeInsets.fromLTRB(14, 4, 16, 8),
        child: Row(children: [
          Tooltip(
            message: 'Volver a la navegación principal',
            child: Semantics(
              button: true,
              label: 'Volver a la navegación principal',
              child: ElizeGlass(
                blur: true,
                highContrast: true,
                radius: 15,
                child: SizedBox(
                  width: 42,
                  height: 42,
                  child: IconButton(
                    onPressed:
                        widget.onExit ?? () => Navigator.of(context).maybePop(),
                    tooltip: 'Volver a la navegación principal',
                    icon: Icon(Icons.home_outlined, color: fg, size: 20),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Center(child: _studentSelector(fg))),
        ]),
      );

  Widget _assistantMark(double size) => SizedBox(
        width: size,
        height: size,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(size * .24),
          child: Transform.scale(
            scale: 1.42,
            child:
                Image.asset('assets/images/app_logo2.png', fit: BoxFit.cover),
          ),
        ),
      );

  Widget _studentSelector(Color fg) => ElizeGlass(
        blur: true,
        highContrast: true,
        radius: 30,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Flexible(
            child: Text(
              _assistantController.studentLabel,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: fg, fontSize: 15),
            ),
          ),
          const SizedBox(width: 10),
          Icon(Icons.keyboard_arrow_down_rounded, color: fg, size: 20),
        ]),
      );

  Widget _welcome(BuildContext context, Color fg, Color subdued, Color edge) =>
      Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 18, 28, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              _assistantMark(48),
              const SizedBox(height: 16),
              Text('Tu día escolar,\nmás simple.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: fg,
                      fontSize: 32,
                      height: 1.15,
                      fontWeight: FontWeight.w300)),
              const SizedBox(height: 12),
              Text('Pregúntame sobre tareas,\nnotas y comunicados.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: subdued, fontSize: 17, height: 1.5)),
              const SizedBox(height: 28),
              _suggestion('¿Qué tengo pendiente?', fg, edge),
              _suggestion('¿Cómo van mis notas?', fg, edge),
              _suggestion('Resume mis comunicados', fg, edge),
            ]),
          ),
        ),
      );

  Widget _suggestion(String text, Color fg, Color edge) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: ElizeGlass(
          blur: true,
          highContrast: true,
          radius: 40,
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _ask(text),
              style: OutlinedButton.styleFrom(
                  foregroundColor: fg,
                  backgroundColor: Colors.transparent,
                  side: BorderSide(color: edge),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: const StadiumBorder()),
              child: Text(text,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w300)),
            ),
          ),
        ),
      );

  Widget _messages(Color fg, Color subdued, Color edge, bool dark) {
    final messages = _assistantController.messages;
    final itemCount =
        messages.length + (_assistantController.isLoading.value ? 1 : 0);
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index >= messages.length) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [
              _assistantMark(27),
              const SizedBox(width: 8),
              Text('Elize está preparando una respuesta…',
                  style: TextStyle(color: subdued, fontSize: 13)),
            ]),
          );
        }

        final message = messages[index];
        if (message.fromUser) {
          return Align(
            alignment: Alignment.centerRight,
            child: Container(
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .78),
              margin: const EdgeInsets.only(left: 44, bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: dark
                    ? const Color(0xFF684B36).withValues(alpha: .94)
                    : const Color(0xFFF1E0CF).withValues(alpha: .96),
                border: Border.all(
                  color: dark
                      ? Colors.white.withValues(alpha: .12)
                      : const Color(0xFFC6A98D).withValues(alpha: .45),
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(19),
                  topRight: Radius.circular(7),
                  bottomLeft: Radius.circular(19),
                  bottomRight: Radius.circular(19),
                ),
              ),
              child: Text(message.text,
                  style: TextStyle(color: fg, fontSize: 14.5, height: 1.4)),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              _assistantMark(27),
              const SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Elize',
                    style: TextStyle(
                        color: fg, fontWeight: FontWeight.w700, fontSize: 13)),
                Text('Asistente escolar',
                    style: TextStyle(color: subdued, fontSize: 10)),
              ]),
            ]),
            const SizedBox(height: 8),
            ElizeGlass(
              blur: true,
              highContrast: true,
              radius: 20,
              margin: const EdgeInsets.only(right: 40),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              child: Text(message.text,
                  style: TextStyle(color: fg, fontSize: 14.5, height: 1.45)),
            ),
            if (message.missing.isNotEmpty) ...[
              const SizedBox(height: 7),
              Text(
                  'Falta seleccionar: ${message.missing.map(_missingLabel).join(', ')}.',
                  style: TextStyle(color: subdued, fontSize: 11)),
            ],
          ]),
        );
      },
    );
  }

  String _missingLabel(String field) => switch (field) {
        'idperiodo' || 'periodo' => 'período',
        'idcurso_paralelo' => 'curso',
        'idclase' => 'clase',
        'idparcial' => 'parcial',
        'idmatricula' => 'matrícula',
        'idmodalidad_detalle' => 'tipo de calificación',
        'tipo' => 'tipo de consulta',
        'dato' => 'dato de búsqueda',
        'pagina' => 'página',
        _ => field.replaceAll('_', ' '),
      };

  Widget _composer(Color fg, Color subdued, Color edge) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        child: ElizeGlass(
          blur: true,
          highContrast: true,
          radius: 32,
          child: SizedBox(
            height: 58,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(children: [
                IconButton(
                    onPressed: () {}, icon: Icon(Icons.add_rounded, color: fg)),
                Container(width: 1, height: 28, color: edge),
                Expanded(
                    child: TextField(
                        controller: _input,
                        onSubmitted: _ask,
                        style: TextStyle(color: fg, fontSize: 14),
                        decoration: InputDecoration(
                            hintText: 'Pregúntale a Elize…',
                            hintStyle: TextStyle(color: subdued),
                            border: InputBorder.none,
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 12)))),
                IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.mic_none_rounded, color: fg)),
                IconButton(
                    onPressed: () => _ask(_input.text),
                    icon: const Icon(Icons.arrow_upward_rounded,
                        color: Colors.white),
                    style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFE97800),
                        fixedSize: const Size(42, 42))),
              ]),
            ),
          ),
        ),
      );
}
