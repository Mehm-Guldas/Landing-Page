import 'package:flutter/material.dart';

class HeaderSection extends StatefulWidget {
  final void Function(String sectionKey)? onMenuTap;
  const HeaderSection({super.key, this.onMenuTap});

  @override
  State<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<HeaderSection> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  double _headerHeight = 104;
  double _fontSize = 32;
  bool _isShrink = false;

  void _onScroll(double offset) {
    final shrink = offset > 24;
    if (shrink != _isShrink) {
      setState(() {
        _isShrink = shrink;
        _headerHeight = shrink ? 64 : 104;
        _fontSize = shrink ? 22 : 32;
      });
    }
  }

  void _handleDrawerMenuTap(String sectionKey) {
    Navigator.of(_scaffoldKey.currentContext!).maybePop();
    if (widget.onMenuTap != null) {
      widget.onMenuTap!(sectionKey);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollInfo) {
        if (scrollInfo.metrics.axis == Axis.vertical) {
          _onScroll(scrollInfo.metrics.pixels);
        }
        return false;
      },
      child: SafeArea(
        child: Material(
          elevation: 6,
          color: Colors.white.withOpacity(0.98),
          child: Container(
            height: _headerHeight,
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 32, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/logo.jpeg',
                      height: isMobile ? 36 : (_isShrink ? 36 : 48),
                      width: isMobile ? 36 : (_isShrink ? 36 : 48),
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 14),
                    Text(
                      'Asel Nakış',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade800,
                        fontSize: _fontSize,
                        fontFamily: 'Montserrat',
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: isMobile
                      ? Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            icon: const Icon(Icons.menu, size: 32, color: Colors.teal),
                            onPressed: () => widget.onMenuTap?.call('drawer'), // Dışarıdan kontrol edilecek
                          ),
                        )
                      : Align(
                          alignment: Alignment.center,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 16,
                            children: [
                              _HeaderMenuButton(title: 'Hakkımızda', sectionKey: 'about', onTap: widget.onMenuTap),
                              _HeaderMenuButton(title: 'Galeri', sectionKey: 'gallery', onTap: widget.onMenuTap),
                              _HeaderMenuButton(title: 'İletişim', sectionKey: 'contact', onTap: widget.onMenuTap),
                              _HeaderMenuButton(title: 'İş Ortaklarımız', sectionKey: 'partners', onTap: widget.onMenuTap),
                              _HeaderMenuButton(title: 'Yaptığımız İşler', sectionKey: 'works', onTap: widget.onMenuTap),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerMenuButton extends StatelessWidget {
  final String title;
  final String sectionKey;
  final void Function(String sectionKey)? onTap;
  const _DrawerMenuButton({required this.title, required this.sectionKey, this.onTap});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500, fontSize: 20, color: Colors.teal)),
      onTap: () => onTap?.call(sectionKey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 4),
      hoverColor: Colors.teal.withOpacity(0.07),
    );
  }
}

class _HeaderMenuButton extends StatefulWidget {
  final String title;
  final String sectionKey;
  final void Function(String sectionKey)? onTap;
  const _HeaderMenuButton({
    required this.title,
    required this.sectionKey,
    this.onTap,
  });

  @override
  State<_HeaderMenuButton> createState() => _HeaderMenuButtonState();
}

class _HeaderMenuButtonState extends State<_HeaderMenuButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: () => widget.onTap?.call(widget.sectionKey),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 17,
              color: _hover ? Colors.teal.shade900 : Colors.teal,
              fontFamily: 'Arial',
              letterSpacing: 0.5,
              decoration: _hover
                  ? TextDecoration.underline
                  : TextDecoration.none,
              decorationThickness: 2,
            ),
            child: Text(widget.title),
          ),
        ),
      ),
    );
  }
}
