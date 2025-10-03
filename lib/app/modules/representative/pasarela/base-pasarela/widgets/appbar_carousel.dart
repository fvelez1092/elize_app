import 'package:elize/app/data/dummy_arrival.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/carousel_card.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/fade_in_animation.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/side_in_animation.dart';
import 'package:elize/app/modules/utils/custom_color.dart';
import 'package:flutter/material.dart';

/// Widget de appbar con carousel de productos
///
/// Componente complejo que incluye:
/// - Header con logo "NIKE" y barra de búsqueda
/// - Carousel automático de productos con indicadores de página
/// - Animaciones de entrada (FadeIn y SideIn)
///
/// Estructura:
/// - Header superior (200px) con fondo color3
/// - Carousel de tarjetas (170px) posicionado sobre el header
/// - Datos de productos obtenidos de dummyArrival
/// 
/// Refactorizado para usar PageView nativo en lugar de flutter_swiper_view
class AppbarCarouselWidget extends StatefulWidget {
  const AppbarCarouselWidget({super.key});

  @override
  State<AppbarCarouselWidget> createState() => _AppbarCarouselWidgetState();
}

class _AppbarCarouselWidgetState extends State<AppbarCarouselWidget> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Autoplay: cambiar página cada 3 segundos
    Future.delayed(const Duration(seconds: 2), _startAutoPlay);
  }

  void _startAutoPlay() {
    if (!mounted) return;
    
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      
      final nextPage = (_currentPage + 1) % dummyArrival.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      
      _startAutoPlay();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width,
      height: 300,
      child: Stack(
        children: [
          // Header con logo y búsqueda
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: FadeInAnimation(
              delay: 1,
              child: Container(
                width: size.width,
                height: 200,
                alignment: Alignment.topCenter,
                padding: const EdgeInsets.symmetric(
                  vertical: 60,
                  horizontal: 20,
                ),
                decoration: const BoxDecoration(
                  color: Color(color3),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25.0),
                    bottomRight: Radius.circular(25.0),
                  ),
                ),
                child: SideInAnimation(
                  delay: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        width: 100,
                        child: Text(
                          'NIKE',
                          style: TextStyle(
                            fontSize: 25.0,
                            color: Color(color1),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.0),
                            color: const Color(color8),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              icon: Icon(Icons.search),
                              hintText: 'Search',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Carousel de productos con PageView
          Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: SizedBox(
              width: size.width,
              height: 170.0,
              child: SideInAnimation(
                delay: 2,
                child: Column(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 20.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: dummyArrival.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            final carouselItem = dummyArrival[index];
                            return CarouselCard(shoes: carouselItem);
                          },
                        ),
                      ),
                    ),
                    // Indicadores de página
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          dummyArrival.length,
                          (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4.0),
                            width: 8.0,
                            height: 8.0,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentPage == index
                                  ? const Color(color3)
                                  : Colors.grey.shade400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
