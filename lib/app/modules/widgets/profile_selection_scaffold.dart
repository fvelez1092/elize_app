import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:flutter/material.dart';

class ProfileSelectionScaffold extends StatelessWidget {
  const ProfileSelectionScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.options,
    required this.canContinue,
    required this.onContinue,
    required this.onExit,
    this.rememberProfile = false,
    this.onRememberProfileChanged,
    this.emptyMessage = 'No hay opciones disponibles para esta cuenta.',
    this.helperText =
        'Puedes cambiar de perfil en cualquier momento desde tu avatar.',
  });

  final String title;
  final String subtitle;
  final List<Widget> options;
  final bool canContinue;
  final VoidCallback onContinue;
  final VoidCallback onExit;
  final bool rememberProfile;
  final ValueChanged<bool>? onRememberProfileChanged;
  final String emptyMessage;
  final String helperText;

  static const _orange = Color(0xFFEB7100);

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final foreground = dark ? Colors.white : const Color(0xFF382316);
    final secondary = dark ? const Color(0xFFD8C5B3) : const Color(0xFF76604F);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const LogoWidget(height: 20, width: 82),
                      const Spacer(),
                      TextButton(
                        onPressed: onExit,
                        style: TextButton.styleFrom(
                          foregroundColor: foreground,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          minimumSize: const Size(42, 32),
                        ),
                        child: const Text(
                          'Salir',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: foreground,
                      fontSize: 20,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: secondary,
                      fontSize: 11,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: options.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          emptyMessage,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: secondary),
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(22, 18, 22, 10),
                      children: options,
                    ),
            ),
            if (onRememberProfileChanged != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 6),
                child: CheckboxListTile(
                  value: rememberProfile,
                  onChanged: (value) =>
                      onRememberProfileChanged!(value ?? false),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    'Abrir siempre este perfil en este dispositivo',
                    style: TextStyle(fontSize: 12, color: foreground),
                  ),
                  activeColor: _orange,
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 10),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: canContinue ? onContinue : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: _orange,
                        disabledBackgroundColor: const Color(0xFFD9D4C2),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: const Text(
                        'Continuar',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    helperText,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.25,
                      color: secondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
