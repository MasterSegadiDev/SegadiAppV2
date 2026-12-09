import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ==========================
  // Disponibilidad (Regla de Niveles)
  // ==========================

  static const Color disponibilidad3 = Color(0xFFBBDEFB); // Azul (3 Libres)
  static const Color disponibilidad2 = Color(0xFFC8E6C9); // Verde (2 Libres)
  static const Color disponibilidad1 = Color(0xFFFFF9C4); // Amarillo (1 Libre)
  static const Color disponibilidad0 = Color(0xFFFFCDD2); // Rojo (Lleno)

  // ==========================
  // Selección y Estado
  // ==========================

  static const Color origenHighlight = Colors.blue;
  static const Color destinoHighlight = Colors.orange;
  static const Color bolitaOcupada = Colors.red;
  static const Color bolitaLibre = Colors.green;
  static const Color nivelBloqueado = Color(0xFFBDBDBD);

  // ==========================
  // Colores principales
  // ==========================

  static const Color primary = Color(0xFF2C522A);
  static const Color primaryDark = Color(0xFF1B321A);
  static const Color primaryLight = Color(0xFFDDE8D0);

  // Paleta principal del diseño de la aplicación
  static const Color primaryGreen = Color(0xFF1E7A3C);
  static const Color primaryGreenSoft = Color(0xFFE1F0E3);

  // ==========================
  // Fondos y superficies
  // ==========================

  static const Color background = Color(0xFFF7F8F6);
  static const Color surfaceDark = Color(0xFF101812);

  // ==========================
  // Textos
  // ==========================

  static const Color textPrimary = Color(0xFF101812);
  static const Color textSecondary = Color(0xFF6B6B66);
  static const Color textMuted = Color(0xFF9A9A94);

  // ==========================
  // Bordes
  // ==========================

  static const Color cardBorder = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFE0E0DA);

  // ==========================
  // Estados
  // ==========================

  static const Color success = Color(0xFF2E7D32);
  static const Color error = Color(0xFFD32F2F);
  static const Color errorRed = Color(0xFFB23A3A);
  static const Color warning = Color(0xFFF9A825);
  static const Color info = Color(0xFF1976D2);

  // ==========================
  // Escala de grises
  // ==========================

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color disabled = Color(0xFFBDBDBD);
}
