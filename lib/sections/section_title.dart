import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? keyName;
  const SectionTitle(this.title, {this.keyName, super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.teal.shade800)),
    );
  }
}
