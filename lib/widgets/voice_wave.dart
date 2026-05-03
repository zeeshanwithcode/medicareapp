import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class VoiceWave extends StatefulWidget {
  final bool isActive;
  final double size;

  const VoiceWave({
    super.key,
    required this.isActive,
    this.size = 200,
  });

  @override
  State<VoiceWave> createState() => _VoiceWaveState();
}

class _VoiceWaveState extends State<VoiceWave>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _pulseController;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    if (widget.isActive) {
      _controller.repeat();
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(VoiceWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _controller.repeat();
      _pulseController.repeat(reverse: true);
    } else if (!widget.isActive && oldWidget.isActive) {
      _controller.stop();
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size * 0.5,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) => CustomPaint(
          painter: _WavePainter(
            progress: _controller.value,
            isActive: widget.isActive,
            randomSeed: _random,
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final double progress;
  final bool isActive;
  final Random randomSeed;

  _WavePainter({
    required this.progress,
    required this.isActive,
    required this.randomSeed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final barCount = 24;
    final barWidth = size.width / (barCount * 2);
    final maxHeight = size.height * 0.8;
    final centerY = size.height / 2;

    for (var i = 0; i < barCount; i++) {
      final normalizedX = i / barCount;
      double height;

      if (isActive) {
        height = maxHeight *
            (0.3 +
                0.7 *
                    sin((normalizedX * pi * 2) + (progress * pi * 2)) *
                    sin((normalizedX * pi * 3) + (progress * pi * 4)) .abs());
      } else {
        height = maxHeight * 0.08;
      }

      final x = i * (barWidth * 2) + barWidth / 2;
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary.withAlpha(isActive ? 230 : 80),
            AppColors.accent.withAlpha(isActive ? 200 : 60),
          ],
        ).createShader(Rect.fromCenter(
          center: Offset(x, centerY),
          width: barWidth,
          height: height,
        ))
        ..style = PaintingStyle.fill;

      final rRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(x, centerY),
          width: barWidth,
          height: height,
        ),
        Radius.circular(barWidth / 2),
      );

      canvas.drawRRect(rRect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) =>
      progress != oldDelegate.progress || isActive != oldDelegate.isActive;
}
