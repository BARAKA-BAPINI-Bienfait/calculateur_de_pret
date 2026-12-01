import 'package:material_ui/material_ui.dart';

import 'dart:async';

import 'package:pret_calculateur/config/app_color.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      //elevation: 0,
      //shape: const Border(top: BorderSide(color: Color(0xFF00BFA5), width: 4)),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CALCULATEUR INTELLIGENT DE',
            style: TextStyle(
              color: Color(0xFF00BFA5),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
          const _TypewriterText(
            text: 'Prêt',
            style: TextStyle(
              color: AppColor.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'en toute fiabilité',
            style: TextStyle(
              color: AppColor.black,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColor.black,
              borderRadius: BorderRadius.circular(34),
            ),
            child: const Text(
              'Intérêt simple',
              style: TextStyle(color: AppColor.champtext, fontSize: 16),
            ),
          ),
        ],
      ),
      toolbarHeight: 140,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(140);
}

// la classe de la creation de l'animation sur le texte pret
class _TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const _TypewriterText({required this.text, required this.style});

  @override
  State<_TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<_TypewriterText> {
  int _count = 0; // nombre de lettres visibles
  Timer? _cycleTimer;
  Timer? _letterTimer;

  @override
  void initState() {
    super.initState();
    _typeLetters();
    _cycleTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() => _count = 0);
      _typeLetters();
    });
  }

  void _typeLetters() {
    _letterTimer?.cancel();
    _letterTimer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (_count >= widget.text.length) {
        timer.cancel();
        return;
      }
      setState(() => _count++);
    });
  }

  @override
  void dispose() {
    _cycleTimer?.cancel();
    _letterTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = widget.text.substring(0, _count);
    final hidden = widget.text.substring(_count);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: shown),
          TextSpan(
            text: hidden,
            style: const TextStyle(color: Colors.transparent),
          ),
        ],
      ),
      style: widget.style,
    );
  }
}
