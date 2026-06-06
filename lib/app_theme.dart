// Fichier de theme centralise — palette inspiree de l'image Library App (LIBRARiiS)
// Mariama Ndiaye — DAR26 — ESMT
//
// Couleurs extraites de l'image :
//   - Background beige creme         : #F1EFE3
//   - Accent vert foret / teal fonce : #173430
//   - Surface (cartes)               : #FDFBF2
//   - Texte sombre (vert fonce)      : #173430
//   - Texte secondaire               : #637873

import 'package:flutter/material.dart';

class AppColors {
  // ── Fond ──────────────────────────────────────────────────────────────
  static const Color background = Color(0xFFF1EFE3); // beige creme
  static const Color backgroundDark = Color(
    0xFF173430,
  ); // vert foret tres fonce

  // ── Surfaces ──────────────────────────────────────────────────────────
  static const Color surface = Color(0xFFFDFBF2); // creme tres clair
  static const Color surfaceLight = Color(
    0xFFE6E3D3,
  ); // beige un peu plus fonce
  static const Color divider = Color(0xFFD6D3C3); // separateur

  // ── Accent principal (Vert foret / Teal) ──────────────────────────────
  static const Color primary = Color(0xFF173430); // vert foret principal
  static const Color primaryLight = Color(0xFF3A5A55); // vert plus clair
  static const Color primaryDark = Color(0xFF0B1F1C); // vert pres du noir

  // ── Accent secondaire ─────────────────────────────────────────────────
  static const Color accent = Color(0xFF173430); // vert foret

  // ── Textes ────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF173430); // vert foret fonce
  static const Color textSecondary = Color(0xFF637873); // gris-vert
  static const Color textOnDark = Color(0xFFF1EFE3); // beige sur fond vert
  static const Color textHint = Color(0xFF90A09B); // placeholder

  // ── Utilitaires ───────────────────────────────────────────────────────
  static const Color error = Color(0xFFD32F2F); // rouge
  static const Color success = Color(0xFF388E3C); // vert
}

// ─────────────────────────────────────────────────────────────────────────────
// ThemeData complet avec la palette Library App (Light Mode)
// ─────────────────────────────────────────────────────────────────────────────
class AppTheme {
  static ThemeData get theme => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      iconTheme: IconThemeData(color: AppColors.textPrimary),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.textOnDark,
      elevation: 6,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        elevation: 0,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      hintStyle: const TextStyle(color: AppColors.textHint),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
  );
}
