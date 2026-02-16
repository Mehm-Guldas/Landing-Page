import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PartnersSection extends StatelessWidget {
  final List<String> partners = const [
    'Firma A', 'Firma B', 'Firma C', 'Firma D',
  ];
  PartnersSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: partners.map((partner) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Chip(label: Text(partner)),
      )).toList(),
    ).animate().fadeIn(duration: 600.ms);
  }
}
