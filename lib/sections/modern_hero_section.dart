import 'package:flutter/material.dart';

class ModernHeroSection extends StatelessWidget {
  const ModernHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.teal.shade50, Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Hayalinizdeki Nakış, Modern Teknolojiyle Buluşuyor',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.teal.shade800,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.3,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Asel Nakış, yaratıcı ekibi ve son teknoloji makine parkuru ile kişiye özel nakış işleme, lazer kesim ve özgün tasarım ürünler sunar.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              color: Colors.teal.shade700,
              fontFamily: 'Arial',
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 24,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: const [
              _FeatureCard(
                icon: Icons.format_paint,
                title: 'Nakış İşleme',
                description: 'En ince detaylarla, yüksek kaliteli nakış uygulamaları.',
              ),
              _FeatureCard(
                icon: Icons.cut,
                title: 'Lazer Kesim',
                description: 'Hassas ve hızlı lazer kesim çözümleri.',
              ),
              _FeatureCard(
                icon: Icons.design_services,
                title: 'Kişiye Özel Tasarım',
                description: 'Hayalinizdeki ürünü birlikte tasarlayalım.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _FeatureCard({required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.08),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.teal.shade100, width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.teal.shade600, size: 40),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade800,
              fontSize: 18,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.teal.shade700,
              fontSize: 15,
              fontFamily: 'Arial',
            ),
          ),
        ],
      ),
    );
  }
}
