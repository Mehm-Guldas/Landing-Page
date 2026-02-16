import 'package:flutter/material.dart';
import 'sections/header_section.dart';
import 'sections/about_us_section.dart';
import 'sections/section_title.dart';
import 'sections/works_section.dart';
import 'sections/partners_section.dart';
import 'sections/modern_hero_section.dart';
import 'sections/gallery_section.dart';
import 'sections/contact_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ringa Nakış',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const LandingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final aboutKey = GlobalKey();
  final galleryKey = GlobalKey();
  final contactKey = GlobalKey();
  final partnersKey = GlobalKey();
  final worksKey = GlobalKey();
  final scrollController = ScrollController();

  void scrollToSection(String sectionKey) {
    final contextMap = {
      'about': aboutKey,
      'gallery': galleryKey,
      'contact': contactKey,
      'partners': partnersKey,
      'works': worksKey,
    };
    final key = contextMap[sectionKey];
    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      endDrawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                child: Row(
                  children: [
                    Image.asset('assets/logo.jpeg', height: 36, width: 36),
                    const SizedBox(width: 12),
                    Text('Asel Nakış', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.bold, fontSize: 22, color: Colors.teal.shade800, letterSpacing: 1.2)),
                  ],
                ),
              ),
              const Divider(),
              ListTile(
                title: const Text('Hakkımızda', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
                onTap: () {
                  Navigator.of(context).maybePop();
                  scrollToSection('about');
                },
              ),
              ListTile(
                title: const Text('Galeri', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
                onTap: () {
                  Navigator.of(context).maybePop();
                  scrollToSection('gallery');
                },
              ),
              ListTile(
                title: const Text('İletişim', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
                onTap: () {
                  Navigator.of(context).maybePop();
                  scrollToSection('contact');
                },
              ),
              ListTile(
                title: const Text('İş Ortaklarımız', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
                onTap: () {
                  Navigator.of(context).maybePop();
                  scrollToSection('partners');
                },
              ),
              ListTile(
                title: const Text('Yaptığımız İşler', style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
                onTap: () {
                  Navigator.of(context).maybePop();
                  scrollToSection('works');
                },
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(child: Text('© 2025 Asel Nakış', style: TextStyle(fontSize: 14, color: Colors.teal.shade200))),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          HeaderSection(
            onMenuTap: (sectionKey) {
              if (sectionKey == 'drawer') {
                _scaffoldKey.currentState?.openEndDrawer();
              } else {
                scrollToSection(sectionKey);
              }
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(key: galleryKey, child: GallerySection()),
                  const SizedBox(height: 40),
                  const ModernHeroSection(),
                  const SizedBox(height: 40),
                  Container(key: aboutKey, child: const AboutUsSection()),
                  const SizedBox(height: 40),
                  SectionTitle('Yaptığımız İşler', keyName: 'isler'),
                  WorksSection(),
                  SectionTitle('İş Ortaklarımız', keyName: 'ortaklar'),
                  PartnersSection(),
                  SectionTitle('İletişim', keyName: 'iletisim'),
                  ContactSection(),
                  const SizedBox(height: 40),
                  Center(child: Text(' 2025 Ringa Nakış', style: TextStyle(color: Colors.grey))),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
