import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WorksSection extends StatelessWidget {
  final List<String> works = const [
    'Endüstriyel Nakış',
    'Kişiye Özel Tasarımlar',
    'Kurumsal Tekstil Çözümleri',
    'Promosyon Ürünleri',
    'Makine Nakışı',
  ];
  WorksSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 24,
      runSpacing: 24,
      children: works.map((work) => Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 220,
          height: 120,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          child: Text(work, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ),
      )).toList(),
    ).animate().fadeIn(duration: 600.ms);
  }
}
