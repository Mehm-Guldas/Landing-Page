import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AboutUsSection extends StatelessWidget {
  const AboutUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Hakkımızda',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.teal.shade800,
                  fontWeight: FontWeight.bold,
                ),
          ).animate().fadeIn(duration: 600.ms),
          const SizedBox(height: 16),
          const Text(
            'Ringa Nakış, kişiye özel nakışta 10 yıllık tecrübesiyle, kalite ve zarafeti bir araya getiriyor. Küçük bir atölyeden doğan markamız, her müşterisine özel ve özenli işler sunmayı amaçlar.',
            style: TextStyle(fontSize: 18, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Kurucumuz Ayşe Hanım, el emeği ve müşteri memnuniyetini her zaman ön planda tutar.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
