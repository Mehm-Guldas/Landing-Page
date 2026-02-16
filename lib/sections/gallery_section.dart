import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GallerySection extends StatefulWidget {
  GallerySection({super.key});

  @override
  State<GallerySection> createState() => _GallerySectionState();
}

class _GallerySectionState extends State<GallerySection> {
  int? _hovered;

  final List<String> images = [
    'assets/gallery1.jpg',
    'assets/gallery2.jpg',
    'assets/gallery3.jpg',
  ];
  int _currentPage = 0;
  late final PageController _pageController;
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      int nextPage = _currentPage + 1;
      if (nextPage >= images.length) nextPage = 0;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage = nextPage);
      _startAutoSlide();
    });
  }

  void _showLightbox(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.85),
      builder: (context) => GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Center(
          child: InteractiveViewer(
            child: Image.asset(imagePath, fit: BoxFit.contain, width: 900),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth > 900 ? 900 : constraints.maxWidth * 0.98;
            return SizedBox(
              height: width * 0.48,
              width: width,
              child: PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  return MouseRegion(
                    onEnter: (_) => setState(() => _hovered = index),
                    onExit: (_) => setState(() => _hovered = null),
                    child: GestureDetector(
                      onTap: () => _showLightbox(context, images[index]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: _hovered == index
                              ? [BoxShadow(color: Colors.black26, blurRadius: 24, spreadRadius: 1)]
                              : [],
                        ),
                        transform: _hovered == index
                            ? (Matrix4.identity()..scale(1.04))
                            : Matrix4.identity(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            images[index],
                            fit: BoxFit.cover,
                            width: width,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ).animate().fadeIn(duration: 600.ms);
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            images.length,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 16 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? Colors.teal : Colors.grey[400],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

