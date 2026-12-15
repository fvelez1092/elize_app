import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'elize_surface.dart';

/// Changes only visibility: destinations, permissions and callbacks stay in the
/// existing dashboards. A persistent handle always allows navigation to return.
class ElizeNavigationScope extends StatefulWidget {
  const ElizeNavigationScope({super.key, required this.child});
  final Widget child;

  @override
  State<ElizeNavigationScope> createState() => _ElizeNavigationScopeState();
}

class _ElizeNavigationScopeState extends State<ElizeNavigationScope> {
  Timer? _timer;
  bool _visible = true;
  bool _keepVisible = true;

  void reveal() {
    _timer?.cancel();
    if (!_visible && mounted) setState(() => _visible = true);
    if (!_keepVisible) {
      _timer = Timer(const Duration(seconds: 4), () {
        if (mounted) setState(() => _visible = false);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _keepVisible = Theme.of(context).platform == TargetPlatform.iOS ||
        MediaQuery.accessibleNavigationOf(context) ||
        MediaQuery.disableAnimationsOf(context);
    reveal();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _NavigationVisibility(
        visible: _visible,
        reveal: reveal,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => reveal(),
          onPointerHover: (_) => reveal(),
          child: NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              if (notification.direction == ScrollDirection.forward) reveal();
              return false;
            },
            child: widget.child,
          ),
        ),
      );
}

class _NavigationVisibility extends InheritedWidget {
  const _NavigationVisibility(
      {required this.visible, required this.reveal, required super.child});
  final bool visible;
  final VoidCallback reveal;

  @override
  bool updateShouldNotify(_NavigationVisibility oldWidget) =>
      oldWidget.visible != visible;
}

class ElizeFloatingNavigation extends StatefulWidget {
  const ElizeFloatingNavigation({super.key, required this.child});
  final Widget child;

  @override
  State<ElizeFloatingNavigation> createState() =>
      _ElizeFloatingNavigationState();
}

class _ElizeFloatingNavigationState extends State<ElizeFloatingNavigation> {
  bool _registered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_registered) {
      _registered = true;
      final reveal = context
          .getInheritedWidgetOfExactType<_NavigationVisibility>()
          ?.reveal;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) reveal?.call();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibility =
        context.dependOnInheritedWidgetOfExactType<_NavigationVisibility>();
    final visible = visibility?.visible ?? true;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        // Preserve the footprint so scroll position and content do not jump.
        child: Stack(alignment: Alignment.center, children: [
          if (!visible)
            IconButton(
              tooltip: 'Mostrar navegación',
              onPressed: visibility?.reveal,
              icon: const Icon(Icons.keyboard_arrow_up_rounded),
            ),
          IgnorePointer(
            ignoring: !visible,
            child: ExcludeSemantics(
              excluding: !visible,
              child: AnimatedOpacity(
                opacity: visible ? 1 : 0,
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 180),
                child: ElizeGlass(
                    radius: 28,
                    blur: true,
                    highContrast: true,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: widget.child)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
