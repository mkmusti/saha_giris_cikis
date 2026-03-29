// lib/widgets/glass_container.dart

import 'dart:ui';
import 'package:flutter/material.dart';

class GlassContainer extends StatelessWidget {
  final double opacity;
  // Hata almamak için burayı double (sayı) olarak tanımlıyoruz
  final double borderRadius;
  final Widget child;
  // YENİ: Kenarlık (border) parametresi eklendi
  final BoxBorder? border;
  final EdgeInsetsGeometry? padding;

  const GlassContainer({
    super.key,
    required this.opacity,
    this.borderRadius = 10.0, // Varsayılan değer
    required this.child,
    this.border, // Constructor'a eklendi
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // BorderRadius.circular içine double değer veriyoruz
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(opacity),
            borderRadius: BorderRadius.circular(borderRadius),
            border: border, // Kenarlığı burada kullanıyoruz
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}