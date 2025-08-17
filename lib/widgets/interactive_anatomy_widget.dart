import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vitalink/theme/app_theme.dart';

class InteractiveAnatomyWidget extends StatefulWidget {
  final Set<String> highlightedParts;
  const InteractiveAnatomyWidget({super.key, required this.highlightedParts});

  @override
  State<InteractiveAnatomyWidget> createState() => _InteractiveAnatomyWidgetState();
}

// Add TickerProviderStateMixin for multiple animations
class _InteractiveAnatomyWidgetState extends State<InteractiveAnatomyWidget>
    with TickerProviderStateMixin {
      
  late AnimationController _drawController;
  late Animation<double> _drawAnimation;

  // --- THIS IS THE NEW, PROFESSIONAL, WIREFRAME SVG BLUEPRINT ---
  // This SVG is designed to look exactly like your inspiration image.
  final String _baseSvgString = '''
  <svg viewBox="0 0 200 400" xmlns="http://www.w3.org/2000/svg">
    <defs>
      <filter id="glow">
        <feGaussianBlur stdDeviation="3.5" result="coloredBlur"/>
        <feMerge>
          <feMergeNode in="coloredBlur"/>
          <feMergeNode in="SourceGraphic"/>
        </feMerge>
      </filter>
    </defs>
    <g id="body-outline" stroke-width="1.5" fill="currentColor" fill-opacity="0.1" style="filter: url(#glow);">
      <!-- Head -->
      <path id="head" d="M100 20 L125 40 L125 70 L100 90 L75 70 L75 40 Z" />
      <!-- Neck -->
      <path id="neck" d="M90 90 L110 90 L115 110 L85 110 Z" />
      <!-- Chest -->
      <path id="chest" d="M85 110 L115 110 L140 160 L60 160 Z" />
      <!-- Abdomen -->
      <path id="abdomen" d="M60 160 L140 160 L130 220 L70 220 Z" />
      <!-- Left Arm -->
      <path id="left-arm" d="M75 115 L40 125 L30 230 L50 235 Z" />
      <!-- Right Arm -->
      <path id="right-arm" d="M125 115 L160 125 L170 230 L150 235 Z" />
      <!-- Left Leg -->
      <path id="left-leg" d="M70 220 L50 380 L80 380 Z" />
      <!-- Right Leg -->
      <path id="right-leg" d="M130 220 L150 380 L120 380 Z" />
    </g>
  </svg>
  ''';

  @override
  void initState() {
    super.initState();
    // This controller manages the "drawing" animation
    _drawController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // 3-second draw animation
    )..forward(); // Start the animation as soon as the widget is built

    _drawAnimation = Tween<double>(begin: 2000, end: 0).animate(
      CurvedAnimation(parent: _drawController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _drawController.dispose();
    super.dispose();
  }

  String _colorizedAndAnimatedSvgString() {
    String finalSvg = _baseSvgString;
    
    final highlightColor = '#${AppTheme.emergencyAccent.value.toRadixString(16).substring(2)}';
    final defaultColor = '#${AppTheme.secondaryGreen.value.toRadixString(16).substring(2)}';
    
    const allParts = ["head", "neck", "chest", "abdomen", "left-arm", "right-arm", "left-leg", "right-leg"];

    for (final partId in allParts) {
      final color = widget.highlightedParts.contains(partId) ? highlightColor : defaultColor;
      final glowOpacity = widget.highlightedParts.contains(partId) ? '0.6' : '0.1';
      
      // We inject the color, opacity, and the drawing animation properties into each path
      final animationStyle = 'stroke-dasharray="2000" stroke-dashoffset="${_drawAnimation.value}"';
      
      finalSvg = finalSvg.replaceAll(
        RegExp('(<path id="$partId")'),
        r'$1' + ' stroke="' + color + '" fill="' + color + '" fill-opacity="' + glowOpacity + '" ' + animationStyle
      );
    }
    
    return finalSvg;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        // AnimatedBuilder rebuilds the SVG on every frame of the "draw" animation
        child: AnimatedBuilder(
          animation: _drawAnimation,
          builder: (context, child) {
            final animatedSvg = _colorizedAndAnimatedSvgString();
            return SvgPicture.string(animatedSvg);
          },
        ),
      ),
    );
  }
}