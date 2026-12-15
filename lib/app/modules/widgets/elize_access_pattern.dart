import 'package:elize/app/themes/elize_theme.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:flutter/material.dart';
import 'logo_widget.dart';
import 'theme_toggle_button.dart';

class ElizeLightPattern extends StatelessWidget {
  const ElizeLightPattern(
      {super.key, required this.panel, this.showThemeToggle = true});
  final Widget panel;
  final bool showThemeToggle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                ElizeGlass(
                  blur: true,
                  highContrast: true,
                  radius: 28,
                  padding: const EdgeInsets.fromLTRB(22, 16, 18, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                          child: Text('ERP EDUCATIVO INTELIGENTE',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                      letterSpacing: 1.2,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary)),
                        ),
                        if (showThemeToggle) const ThemeToggleButton(),
                      ]),
                      const SizedBox(height: 10),
                      Text.rich(
                        const TextSpan(children: [
                          TextSpan(
                              text: 'No es una app de consultas.\n',
                              style: TextStyle(fontWeight: FontWeight.w300)),
                          TextSpan(
                              text: 'Es su institución en tiempo real.',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ]),
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(height: 1.15),
                      ),
                      const SizedBox(height: 18),
                      Row(children: [
                        const LogoWidget(width: 112, height: 24),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text('Enterprise Resource Planning',
                                style: Theme.of(context).textTheme.bodySmall)),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElizeGlass(
                  blur: true,
                  highContrast: true,
                  radius: 28,
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
                  child: panel,
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class ElizeAccessSheet extends StatelessWidget {
  const ElizeAccessSheet(
      {super.key,
      required this.title,
      required this.description,
      required this.child,
      this.onBack,
      this.scrollController,
      this.footer});
  final String title;
  final String description;
  final Widget child;
  final VoidCallback? onBack;
  final ScrollController? scrollController;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                controller: scrollController,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: ElizeGlass(
                      blur: true,
                      highContrast: true,
                      radius: 28,
                      padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            SizedBox(
                              width: 48,
                              child: onBack == null
                                  ? null
                                  : IconButton(
                                      tooltip: 'Volver',
                                      onPressed: onBack,
                                      icon: const Icon(
                                          Icons.chevron_left_rounded),
                                    ),
                            ),
                            const Expanded(
                              child: Center(
                                child: LogoWidget(width: 100, height: 22),
                              ),
                            ),
                            const ThemeToggleButton(),
                          ]),
                          const SizedBox(height: 24),
                          Text(title, style: theme.textTheme.headlineSmall),
                          const SizedBox(height: 10),
                          Text(
                            description,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: theme.colorScheme.onSecondary,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 26),
                          child,
                          const SizedBox(height: 28),
                          const Spacer(),
                          if (footer != null) footer!,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ElizeAccessNote extends StatelessWidget {
  const ElizeAccessNote({
    super.key,
    required this.text,
    this.title,
    this.icon = Icons.info_outline_rounded,
  });
  final String text;
  final String? title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
          color: context.elize.glass,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.elize.edge)),
      padding: const EdgeInsets.all(16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 18, color: theme.colorScheme.secondary),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (title != null) ...[
            Text(title!, style: theme.textTheme.labelLarge),
            const SizedBox(height: 4)
          ],
          Text(text,
              style: theme.textTheme.bodySmall!
                  .copyWith(color: theme.colorScheme.onSecondary, height: 1.5)),
        ])),
      ]),
    );
  }
}
