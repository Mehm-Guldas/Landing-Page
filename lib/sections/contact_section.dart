import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bize Ulaşın', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.phone, color: Colors.teal),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => launchUrl(Uri.parse('tel:+905551112233')),
                child: const Text('+90 555 111 22 33', style: TextStyle(fontSize: 16, color: Colors.blue)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.email, color: Colors.teal),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => launchUrl(Uri.parse('mailto:info@ringa.com')),
                child: const Text('info@ringa.com', style: TextStyle(fontSize: 16, color: Colors.blue)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.teal),
              const SizedBox(width: 8),
              const Text('İstanbul, Türkiye', style: TextStyle(fontSize: 16)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms);
  }
}
