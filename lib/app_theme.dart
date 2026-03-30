import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ── Palette ────────────────────────────────────────────────────────────────
const kCream      = Color(0xFFFAF7F2);   // warm background
const kPaper      = Color(0xFFF3EDE3);   // card / input fill
const kStroke     = Color(0xFFDDD5C8);   // borders
const kTerra      = Color(0xFFC4622D);   // terracotta accent
const kTerraLight = Color(0x1AC4622D);   // tinted fills
const kForest     = Color(0xFF2D5016);   // deep green secondary
const kInk        = Color(0xFF1C1712);   // primary text
const kAsh        = Color(0xFF7A6E63);   // muted text
const kDanger     = Color(0xFFB53030);   // delete red

// ── System chrome ──────────────────────────────────────────────────────────
const kSystemOverlay = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.dark,
  statusBarBrightness: Brightness.light,
);

// ── Theme ──────────────────────────────────────────────────────────────────
ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: kCream,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme.light(
        primary: kTerra,
        onPrimary: Colors.white,
        secondary: kForest,
        onSecondary: Colors.white,
        surface: kPaper,
        onSurface: kInk,
        outline: kStroke,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: kCream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: kSystemOverlay,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: kInk,
          letterSpacing: 0.2,
        ),
        iconTheme: IconThemeData(color: kAsh, size: 22),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kPaper,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kStroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kStroke),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kTerra, width: 1.8),
        ),
        labelStyle: const TextStyle(color: kAsh, fontSize: 14),
        hintStyle: const TextStyle(color: kStroke, fontSize: 14),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kTerra,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: kTerra,
          textStyle: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: kPaper,
        side: const BorderSide(color: kStroke),
        labelStyle: const TextStyle(
          color: kAsh,
          fontSize: 12,
          fontFamily: 'Georgia',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: kInk,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontFamily: 'Georgia',
          fontSize: 13,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: kTerra,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: const DividerThemeData(
        color: kStroke,
        thickness: 1,
        space: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: kCream,
        selectedItemColor: kTerra,
        unselectedItemColor: kAsh,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 11,
        ),
      ),
    );
