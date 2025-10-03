import 'package:flutter/material.dart';

/// Widget que anima la aparición de un hijo con efecto lateral
///
/// Anima tanto la opacidad como el desplazamiento horizontal,
/// creando un efecto de entrada suave desde la izquierda.
///
/// Parámetros:
/// - [delay]: Multiplicador del retraso inicial (300ms * delay)
/// - [child]: Widget hijo a animar
/// 
/// Refactorizado para usar AnimationController nativo en lugar de simple_animations
class SideInAnimation extends StatefulWidget {
  final int delay;
  final Widget? child;

  const SideInAnimation({super.key, this.delay = 0, this.child});

  @override
  State<SideInAnimation> createState() => _SideInAnimationState();
}

class _SideInAnimationState extends State<SideInAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _translateAnimation;

  @override
  void initState() {
    super.initState();
    
    // Inicializar controller con duración de 500ms
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Animación de opacidad de 0.0 a 1.0
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    // Animación de desplazamiento horizontal de 30.0 a 0.0
    _translateAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    // Iniciar animación con delay
    Future.delayed(Duration(milliseconds: 300 * widget.delay), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.translate(
            offset: Offset(_translateAnimation.value, 0),
            child: child,
          ),
        );
      },
    );
  }
}
