import 'package:flutter/material.dart';

/// Camera overlay widget that displays corner brackets
/// Similar to the design shown in the Pashu Saathi app
class CameraOverlay extends StatelessWidget {
  const CameraOverlay({super.key, this.top, this.bottom, this.left, this.right, this.height});
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Top-left corner
        Positioned(
          top: top ?? 40,
          left: left ?? 40,
          child: _buildCornerBracket(
            topLeft: true,
            topRight: false,
            bottomLeft: false,
            bottomRight: false,
          ),
        ),
        
        // Top-right corner
        Positioned(
          top: top ?? 40,
          right: right ?? 40,
          child: _buildCornerBracket(
            topLeft: false,
            topRight: true,
            bottomLeft: false,
            bottomRight: false,
          ),
        ),
        
        // Bottom-left corner
        Positioned(
          bottom: bottom ?? 40,
          left: left ?? 40,
          child: _buildCornerBracket(
            topLeft: false,
            topRight: false,
            bottomLeft: true,
            bottomRight: false,
          ),
        ),
        
        // Bottom-right corner
        Positioned(
          bottom: bottom ?? 40,
          right: right ?? 40,
          child: _buildCornerBracket(
            topLeft: false,
            topRight: false,
            bottomLeft: false,
            bottomRight: true,
          ),
        ),
        
        // Center focus indicator (optional)
        Center(
          child: Container(
            width: 200,
            height: height ?? 200,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }

  /// Build corner bracket widget
  Widget _buildCornerBracket({
    required bool topLeft,
    required bool topRight,
    required bool bottomLeft,
    required bool bottomRight,
  }) {
    return CustomPaint(
      size: const Size(40, 40),
      painter: CornerBracketPainter(
        topLeft: topLeft,
        topRight: topRight,
        bottomLeft: bottomLeft,
        bottomRight: bottomRight,
      ),
    );
  }
}

/// Custom painter for drawing corner brackets
class CornerBracketPainter extends CustomPainter {
  final bool topLeft;
  final bool topRight;
  final bool bottomLeft;
  final bool bottomRight;

  CornerBracketPainter({
    required this.topLeft,
    required this.topRight,
    required this.bottomLeft,
    required this.bottomRight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final bracketLength = size.width * 0.6;
    final cornerRadius = 8.0; // Radio para las esquinas curvas

    if (topLeft) {
      // Draw top-left curved corner bracket
      final path = Path();
      path.moveTo(0, bracketLength);
      path.lineTo(0, cornerRadius);
      path.arcToPoint(
        Offset(cornerRadius, 0),
        radius: Radius.circular(cornerRadius),
        clockwise: true,
      );
      path.lineTo(bracketLength, 0);
      canvas.drawPath(path, paint);
    }

    if (topRight) {
      // Draw top-right curved corner bracket
      final path = Path();
      path.moveTo(size.width - bracketLength, 0);
      path.lineTo(size.width - cornerRadius, 0);
      path.arcToPoint(
        Offset(size.width, cornerRadius),
        radius: Radius.circular(cornerRadius),
        clockwise: true,
      );
      path.lineTo(size.width, bracketLength);
      canvas.drawPath(path, paint);
    }

    if (bottomLeft) {
      // Draw bottom-left curved corner bracket
      final path = Path();
      path.moveTo(0, size.height - bracketLength);
      path.lineTo(0, size.height - cornerRadius);
      path.arcToPoint(
        Offset(cornerRadius, size.height),
        radius: Radius.circular(cornerRadius),
        clockwise: false,
      );
      path.lineTo(bracketLength, size.height);
      canvas.drawPath(path, paint);
    }

    if (bottomRight) {
      // Draw bottom-right curved corner bracket
      final path = Path();
      path.moveTo(size.width - bracketLength, size.height);
      path.lineTo(size.width - cornerRadius, size.height);
      path.arcToPoint(
        Offset(size.width, size.height - cornerRadius),
        radius: Radius.circular(cornerRadius),
        clockwise: false,
      );
      path.lineTo(size.width, size.height - bracketLength);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
