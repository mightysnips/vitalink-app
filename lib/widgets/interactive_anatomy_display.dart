import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vitalink/theme/app_theme.dart';

class InteractiveAnatomyDisplay extends StatefulWidget {
  final Set<String> highlightedParts;
  const InteractiveAnatomyDisplay({super.key, required this.highlightedParts});

  @override
  State<InteractiveAnatomyDisplay> createState() => _InteractiveAnatomyDisplayState();
}

class _InteractiveAnatomyDisplayState extends State<InteractiveAnatomyDisplay>
    with TickerProviderStateMixin {
      
  Future<String>? _svgStringFuture;
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;

  @override
  void initState() {
    super.initState();
    _svgStringFuture = rootBundle.loadString('assets/images/body_diagram.svg');
    
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _breathingAnimation = Tween<double>(begin: 0.0, end: 0.05).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  String _colorizedSvgString(String originalSvg) {
    String colorizedSvg = originalSvg;
    
    final highlightColor = '#${AppTheme.emergencyAccent.value.toRadixString(16).substring(2)}';
    final defaultColor = '#${AppTheme.secondaryGreen.value.toRadixString(16).substring(2)}';
    
    const allParts = ["head", "neck", "chest", "abdomen", "left-arm", "right-arm", "left-leg", "right-leg"];

    for (final partId in allParts) {
      final color = widget.highlightedParts.contains(partId) ? highlightColor : defaultColor;
      final glowOpacity = widget.highlightedParts.contains(partId) ? '0.5' : '0.1';
      
      // These replace functions will now work correctly because the SVG is properly formatted
      colorizedSvg = colorizedSvg.replaceAll(
        RegExp('(<path id="$partId".*?)stroke="currentColor"'),
        r'$1stroke="' + color + r'"'
      );
      colorizedSvg = colorizedSvg.replaceAll(
        RegExp('(<path id="$partId".*?)fill="currentColor"'),
        r'$1fill="' + color + r'"'
      );
       colorizedSvg = colorizedSvg.replaceAll(
        RegExp('(<path id="$partId".*?)fill-opacity="0.1"'),
        r'$1fill-opacity="' + glowOpacity + r'"'
      );
    }
    
    return colorizedSvg;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<String>(
          future: _svgStringFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final colorizedSvg = _colorizedSvgString(snapshot.data!);
            
            return AnimatedBuilder(
              animation: _breathingAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1.0 + _breathingAnimation.value,
                  child: SvgPicture.string(colorizedSvg),
                );
              },
            );
          },
        ),
      ),
    );
  }
}