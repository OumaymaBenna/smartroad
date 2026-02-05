import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../services/voice_search_service.dart';

class VoiceSearchButton extends StatefulWidget {
  final Function(String) onResult;
  final Function(String?) onQueryProcessed;

  const VoiceSearchButton({
    super.key,
    required this.onResult,
    required this.onQueryProcessed,
  });

  @override
  State<VoiceSearchButton> createState() => _VoiceSearchButtonState();
}

class _VoiceSearchButtonState extends State<VoiceSearchButton>
    with TickerProviderStateMixin {
  final VoiceSearchService _voiceService = VoiceSearchService();
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late AnimationController _rippleController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _rippleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _voiceService.initialize();
    
    // Pulse animation
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
    
    // Rotation animation
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    
    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _rotationController,
        curve: Curves.linear,
      ),
    );
    
    // Ripple animation
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    
    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    _rippleController.dispose();
    _voiceService.cancel();
    super.dispose();
  }

  Future<void> _startListening() async {
    if (_voiceService.isListening) {
      _voiceService.stopListening();
      _pulseController.stop();
      _rotationController.stop();
      setState(() {
        _isPressed = false;
      });
      return;
    }

    setState(() {
      _isPressed = true;
    });
    
    _pulseController.repeat();
    _rotationController.repeat();
    _rippleController.forward(from: 0);
    
    final result = await _voiceService.startListening();
    
    if (result != null && result.isNotEmpty) {
      widget.onResult(result);
      final processedQuery = _voiceService.processQuery(result);
      widget.onQueryProcessed(processedQuery);
    }
    
    _pulseController.stop();
    _rotationController.stop();
    _rippleController.reverse();
    setState(() {
      _isPressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
      },
      onTapUp: (_) {
        _startListening();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
      },
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _pulseAnimation,
          _rotationAnimation,
          _rippleAnimation,
        ]),
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // Ripple effect
              if (_voiceService.isListening)
                Container(
                  width: 60 + (_rippleAnimation.value * 40),
                  height: 60 + (_rippleAnimation.value * 40),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.grey.shade700.withValues(
                          alpha: 0.3 * (1 - _rippleAnimation.value),
                        ),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              
              // Outer glow
              if (_voiceService.isListening)
                Container(
                  width: 60 + (_pulseAnimation.value * 20),
                  height: 60 + (_pulseAnimation.value * 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.black.withValues(
                          alpha: 0.2 * (1 - _pulseAnimation.value * 0.5),
                        ),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              
              // Main button
              Transform.scale(
                scale: _isPressed ? 0.95 : 1.0,
                child: Transform.rotate(
                  angle: _voiceService.isListening
                      ? _rotationAnimation.value * 2 * 3.14159
                      : 0,
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _voiceService.isListening
                            ? [
                                Colors.grey.shade700,
                                Colors.black,
                              ]
                            : [
                                Colors.grey.shade600,
                                Colors.grey.shade800,
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_voiceService.isListening
                                  ? Colors.black
                                  : Colors.grey.shade700)
                              .withValues(alpha: 0.4),
                          blurRadius: 15 + (_pulseAnimation.value * 5),
                          spreadRadius: 2,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.1),
                          blurRadius: 5,
                          spreadRadius: -2,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Icon(
                      _voiceService.isListening
                          ? FontAwesomeIcons.microphoneSlash
                          : FontAwesomeIcons.microphone,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
