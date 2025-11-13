import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static const Color _primaryLight = Color(0xFF3B82F6); 
  static const Color _secondaryLight = Color(0xFF60A5FA);
  static const Color _backgroundLight = Color(0xFFF8F9FA);
  static const Color _surfaceLight = Color(0xFFFFFFFF);
  static const Color _onBackgroundLight = Color(0xFF1F2937);
  static const Color _outlineLight = Color(0xFFE5E7EB);

  static const Color _primaryDark = Color(0xFF60A5FA);
  static const Color _secondaryDark = Color(0xFF3B82F6);
  static const Color _backgroundDark = Color(0xFF1F2937);
  static const Color _surfaceDark = Color(0xFF374151);
  static const Color _onBackgroundDark = Color(0xFFF3F4F6);
  static const Color _outlineDark = Color(0xFF4B5563);
  
  static final ThemeData _commonTheme = ThemeData(
    useMaterial3: true,
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide.none,
      ),
      filled: true,
      contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
      ),
    ),
    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      selectedTileColor: _primaryLight.withOpacity(0.1),
    ),
    dialogTheme: DialogThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
    chipTheme: ChipThemeData(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      side: BorderSide.none,
    ),
    dataTableTheme: DataTableThemeData(
      headingRowHeight: 56.h,
      dataRowMinHeight: 60.h,
      dataRowMaxHeight: 60.h,
      
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
      ),
      headingTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
      ),
    ),
    iconTheme: IconThemeData(
      size: 20.sp,
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  static ThemeData get lightTheme {
    final baseTheme = ThemeData.light(useMaterial3: true);
    final baseTextTheme = GoogleFonts.interTextTheme(baseTheme.textTheme);

    return baseTheme.copyWith(
      cardTheme: _commonTheme.cardTheme.copyWith(
        color: _surfaceLight,
        surfaceTintColor: Colors.transparent,
        shadowColor: _primaryLight.withOpacity(0.05),
      ),
      inputDecorationTheme: _commonTheme.inputDecorationTheme.copyWith(
        fillColor: _surfaceLight,
        hintStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundLight.withOpacity(0.5)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: _primaryLight, width: 2.0),
        ),
      ),
      bottomNavigationBarTheme: _commonTheme.bottomNavigationBarTheme.copyWith(
        backgroundColor: _surfaceLight,
        selectedItemColor: _primaryLight,
        unselectedItemColor: _onBackgroundLight.withOpacity(0.6),
      ),
      filledButtonTheme: _commonTheme.filledButtonTheme,
      textButtonTheme: _commonTheme.textButtonTheme
,      
      outlinedButtonTheme: _commonTheme.outlinedButtonTheme,
      listTileTheme: _commonTheme.listTileTheme.copyWith(
        iconColor: _onBackgroundLight.withOpacity(0.7),
        textColor: _onBackgroundLight,
        selectedColor: _primaryLight,
        selectedTileColor: _primaryLight.withOpacity(0.1),
      ),
      dialogTheme: _commonTheme.dialogTheme.copyWith(
        backgroundColor: _surfaceLight,
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(color: _onBackgroundLight, fontSize: 18.sp),
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundLight.withOpacity(0.8)),
      ),
      chipTheme: _commonTheme.chipTheme.copyWith(
        backgroundColor: _primaryLight.withOpacity(0.1),
        labelStyle: TextStyle(color: _primaryLight, fontWeight: FontWeight.w500),
      ),
      dataTableTheme: _commonTheme.dataTableTheme.copyWith(
        headingRowColor: MaterialStateProperty.all(_backgroundLight),
        dataRowColor: MaterialStateProperty.all(_surfaceLight),
        dividerThickness: 1,
        dataTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundLight),
        headingTextStyle: _commonTheme.dataTableTheme.headingTextStyle?.copyWith(color: _onBackgroundLight.withOpacity(0.7)),
      ),
      iconTheme: _commonTheme.iconTheme.copyWith(
        color: _onBackgroundLight.withOpacity(0.7),
      ),

      brightness: Brightness.light,
      primaryColor: _primaryLight,
      scaffoldBackgroundColor: _backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: _primaryLight,
        secondary: _secondaryLight,
        background: _backgroundLight,
        surface: _surfaceLight,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onBackground: _onBackgroundLight,
        onSurface: _onBackgroundLight,
        error: Colors.redAccent,
        onError: Colors.white,
        outline: _outlineLight,
        surfaceTint: Colors.transparent,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _backgroundLight,
        foregroundColor: _onBackgroundLight,
        elevation: 0,
        scrolledUnderElevation: 0.5,
      ),
      
      textTheme: _buildTextTheme(baseTextTheme, _onBackgroundLight),
    );
  }

  static ThemeData get darkTheme {
    final baseTheme = ThemeData.dark(useMaterial3: true);
    final baseTextTheme = GoogleFonts.interTextTheme(baseTheme.textTheme);

    return baseTheme.copyWith(
      cardTheme: _commonTheme.cardTheme.copyWith(
        color: _surfaceDark,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black.withOpacity(0.1),
      ),
      inputDecorationTheme: _commonTheme.inputDecorationTheme.copyWith(
        fillColor: _surfaceDark,
        hintStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundDark.withOpacity(0.5)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: _primaryDark, width: 2.0),
        ),
      ),
      bottomNavigationBarTheme: _commonTheme.bottomNavigationBarTheme.copyWith(
        backgroundColor: _surfaceDark,
        selectedItemColor: _primaryDark,
        unselectedItemColor: _onBackgroundDark.withOpacity(0.6),
      ),
      filledButtonTheme: _commonTheme.filledButtonTheme,
      
      listTileTheme: _commonTheme.listTileTheme.copyWith(
        iconColor: _onBackgroundDark.withOpacity(0.7),
        textColor: _onBackgroundDark,
        selectedColor: _primaryDark,
        selectedTileColor: _primaryDark.withOpacity(0.1),
      ),
      dialogTheme: _commonTheme.dialogTheme.copyWith(
        backgroundColor: _surfaceDark,
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(color: _onBackgroundDark, fontSize: 18.sp),
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundDark.withOpacity(0.8)),
      ),
      chipTheme: _commonTheme.chipTheme.copyWith(
        backgroundColor: _primaryDark.withOpacity(0.1),
        labelStyle: TextStyle(color: _primaryDark, fontWeight: FontWeight.w500),
      ),
      dataTableTheme: _commonTheme.dataTableTheme.copyWith(
        headingRowColor: MaterialStateProperty.all(_surfaceDark),
        dataRowColor: MaterialStateProperty.all(_surfaceDark),
        dividerThickness: 1,
        dataTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _onBackgroundDark),
        headingTextStyle: _commonTheme.dataTableTheme.headingTextStyle?.copyWith(color: _onBackgroundDark.withOpacity(0.7)),
      ),
      iconTheme: _commonTheme.iconTheme.copyWith(
        color: _onBackgroundDark.withOpacity(0.7),
      ),

      brightness: Brightness.dark,
      primaryColor: _primaryDark,
      scaffoldBackgroundColor: _backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: _primaryDark,
        secondary: _secondaryDark,
        background: _backgroundDark,
        surface: _surfaceDark,
        onPrimary: _backgroundDark,
        onSecondary: Colors.white,
        onBackground: _onBackgroundDark,
        onSurface: _onBackgroundDark,
        error: Colors.redAccent,
        onError: Colors.white,
        outline: _outlineDark,
        surfaceTint: Colors.transparent,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _backgroundDark,
        foregroundColor: _onBackgroundDark,
        elevation: 0,
        scrolledUnderElevation: 0.5,
      ),
      textTheme: _buildTextTheme(baseTextTheme, _onBackgroundDark),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, Color color) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(fontSize: 57.sp, color: color, fontWeight: FontWeight.w400),
      displayMedium: base.displayMedium?.copyWith(fontSize: 45.sp, color: color, fontWeight: FontWeight.w400),
      displaySmall: base.displaySmall?.copyWith(fontSize: 36.sp, color: color, fontWeight: FontWeight.w400),
      
      headlineLarge: base.headlineLarge?.copyWith(fontSize: 32.sp, color: color, fontWeight: FontWeight.w600),
      headlineMedium: base.headlineMedium?.copyWith(fontSize: 28.sp, color: color, fontWeight: FontWeight.w600),
      headlineSmall: base.headlineSmall?.copyWith(fontSize: 24.sp, color: color, fontWeight: FontWeight.w600),
      
      titleLarge: base.titleLarge?.copyWith(fontSize: 20.sp, color: color, fontWeight: FontWeight.w600),
      titleMedium: base.titleMedium?.copyWith(fontSize: 16.sp, color: color, fontWeight: FontWeight.w600),
      titleSmall: base.titleSmall?.copyWith(fontSize: 14.sp, color: color, fontWeight: FontWeight.w500),
      
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 16.sp, color: color, fontWeight: FontWeight.w400),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 14.sp, color: color, fontWeight: FontWeight.w400),
      bodySmall: base.bodySmall?.copyWith(fontSize: 12.sp, color: color, fontWeight: FontWeight.w400),
      
      labelLarge: base.labelLarge?.copyWith(fontSize: 14.sp, color: color, fontWeight: FontWeight.w500),
      labelMedium: base.labelMedium?.copyWith(fontSize: 12.sp, color: color, fontWeight: FontWeight.w500),
      labelSmall: base.labelSmall?.copyWith(fontSize: 11.sp, color: color, fontWeight: FontWeight.w500),
    ).apply(
      bodyColor: color,
      displayColor: color,
    );
  }
}