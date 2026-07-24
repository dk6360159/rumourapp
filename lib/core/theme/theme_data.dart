import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
//  DriverBook — App Theme
//  Usage:
//    MaterialApp(
//      theme: AppTheme.light,
//      darkTheme: AppTheme.dark,
//      themeMode: ThemeMode.system,
//    )
//
//  Access custom colors anywhere:
//    Theme.of(context).extension<AppColors>()!
// ─────────────────────────────────────────────

// ══════════════════════════════════════════════
//  COLOR TOKENS  (raw palette — do not use directly in UI)
// ══════════════════════════════════════════════
class _Palette {
  // Brand — Teal Green
  static const brand50  = Color(0xFFE1F5EE);
  static const brand100 = Color(0xFF9FE1CB);
  static const brand200 = Color(0xFF5DCAA5);
  static const brand400 = Color(0xFF1D9E75); // primary
  static const brand600 = Color(0xFF0F6E56);
  static const brand800 = Color(0xFF085041);
  static const brand900 = Color(0xFF04342C);

  // Error — Red
  static const red50  = Color(0xFFFCEBEB);
  static const red200 = Color(0xFFF09595);
  static const red400 = Color(0xFFE24B4A);
  static const red600 = Color(0xFFA32D2D);
  static const red800 = Color(0xFF791F1F);

  // Warning — Amber
  static const amber50  = Color(0xFFFAEEDA);
  static const amber200 = Color(0xFFEF9F27);
  static const amber400 = Color(0xFFBA7517);
  static const amber600 = Color(0xFF854F0B);

  // Success — Green (distinct from brand for semantic use)
  static const green50  = Color(0xFFEAF3DE);
  static const green400 = Color(0xFF639922);
  static const green600 = Color(0xFF3B6D11);

  // Info — Blue
  static const blue50  = Color(0xFFE6F1FB);
  static const blue400 = Color(0xFF378ADD);
  static const blue600 = Color(0xFF185FA5);

  // Purple (insurance, subscription badges)
  static const purple50  = Color(0xFFEEEDFE);
  static const purple400 = Color(0xFF7F77DD);
  static const purple600 = Color(0xFF534AB7);
  static const purple800 = Color(0xFF3C3489);

  // Coral (cancel / negative actions)
  static const coral50  = Color(0xFFFAECE7);
  static const coral400 = Color(0xFFD85A30);
  static const coral600 = Color(0xFF993C1D);

  // Neutral grays
  static const gray50   = Color(0xFFF1EFE8);
  static const gray100  = Color(0xFFD3D1C7);
  static const gray200  = Color(0xFFB4B2A9);
  static const gray400  = Color(0xFF888780);
  static const gray600  = Color(0xFF5F5E5A);
  static const gray800  = Color(0xFF444441);
  static const gray900  = Color(0xFF2C2C2A);

  // Pure
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF0D0D0D);
}

// ══════════════════════════════════════════════
//  CUSTOM COLOR EXTENSION
//  All semantic / component colors live here.
//  Access via: Theme.of(context).extension<AppColors>()!
// ══════════════════════════════════════════════
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    // ── Brand ──
    required this.brandPrimary,
    required this.brandLight,
    required this.brandDark,
    required this.brandSurface,

    // ── Income / Earning (green tint) ──
    required this.incomeText,
    required this.incomeSurface,

    // ── Expense / Loss (red tint) ──
    required this.expenseText,
    required this.expenseSurface,

    // ── Trip type badges ──
    required this.badgeNewText,
    required this.badgeNewSurface,
    required this.badgeDoneText,
    required this.badgeDoneSurface,
    required this.badgeCancelText,
    required this.badgeCancelSurface,

    // ── Expense category icon backgrounds ──
    required this.iconPetrolBg,
    required this.iconPetrolFg,
    required this.iconRepairBg,
    required this.iconRepairFg,
    required this.iconInsuranceBg,
    required this.iconInsuranceFg,
    required this.iconTripBg,
    required this.iconTripFg,

    // ── OTP / form fills ──
    required this.otpActiveBorder,
    required this.otpActiveFill,
    required this.otpActiveText,

    // ── Progress bar ──
    required this.progressTrack,
    required this.progressFill,

    // ── Toggle pill ──
    required this.toggleOnBg,
    required this.toggleOffBg,
    required this.toggleThumb,

    // ── Bottom sheet handle ──
    required this.sheetHandle,

    // ── Public profile banner ──
    required this.profileBannerBg,
    required this.profileBannerText,
    required this.profileBannerSubText,
    required this.profileBannerLinkBg,

    // ── Stat card ──
    required this.statCardBg,
    required this.statHighlight,

    // ── Photo upload placeholder ──
    required this.photoSlotBg,
    required this.photoSlotBorder,
    required this.photoSlotIcon,

    // ── Dashed add button ──
    required this.dashedBorder,
    required this.dashedText,

    // ── Destructive ──
    required this.destructive,
    required this.destructiveSurface,

    // ── Warning / info tip ──
    required this.infoTipBg,
    required this.infoTipText,

    // ── Pricing stepper ──
    required this.stepperActiveBg,
    required this.stepperActiveIcon,
    required this.stepperInactiveBg,
    required this.stepperInactiveIcon,

    // ── Divider ──
    required this.divider,

    // ── Star rating ──
    required this.starColor,

    // ── Purple (subscription / insurance) ──
    required this.accentPurpleBg,
    required this.accentPurpleFg,

    // ── Home header ──
    required this.homeHeaderBg,
    required this.homeHeaderText,
    required this.homeHeaderSubText,
    required this.homeStatusBg,
    required this.homeStatusDot,
    required this.homeOnPillBg,
    required this.homeOnPillText,
  });

  // ── Brand ──
  final Color brandPrimary;
  final Color brandLight;
  final Color brandDark;
  final Color brandSurface;

  // ── Income ──
  final Color incomeText;
  final Color incomeSurface;

  // ── Expense ──
  final Color expenseText;
  final Color expenseSurface;

  // ── Badges ──
  final Color badgeNewText;
  final Color badgeNewSurface;
  final Color badgeDoneText;
  final Color badgeDoneSurface;
  final Color badgeCancelText;
  final Color badgeCancelSurface;

  // ── Category icons ──
  final Color iconPetrolBg;
  final Color iconPetrolFg;
  final Color iconRepairBg;
  final Color iconRepairFg;
  final Color iconInsuranceBg;
  final Color iconInsuranceFg;
  final Color iconTripBg;
  final Color iconTripFg;

  // ── OTP ──
  final Color otpActiveBorder;
  final Color otpActiveFill;
  final Color otpActiveText;

  // ── Progress ──
  final Color progressTrack;
  final Color progressFill;

  // ── Toggle ──
  final Color toggleOnBg;
  final Color toggleOffBg;
  final Color toggleThumb;

  // ── Sheet ──
  final Color sheetHandle;

  // ── Profile banner ──
  final Color profileBannerBg;
  final Color profileBannerText;
  final Color profileBannerSubText;
  final Color profileBannerLinkBg;

  // ── Stat card ──
  final Color statCardBg;
  final Color statHighlight;

  // ── Photo slot ──
  final Color photoSlotBg;
  final Color photoSlotBorder;
  final Color photoSlotIcon;

  // ── Dashed ──
  final Color dashedBorder;
  final Color dashedText;

  // ── Destructive ──
  final Color destructive;
  final Color destructiveSurface;

  // ── Info tip ──
  final Color infoTipBg;
  final Color infoTipText;

  // ── Stepper ──
  final Color stepperActiveBg;
  final Color stepperActiveIcon;
  final Color stepperInactiveBg;
  final Color stepperInactiveIcon;

  // ── Divider ──
  final Color divider;

  // ── Star ──
  final Color starColor;

  // ── Purple ──
  final Color accentPurpleBg;
  final Color accentPurpleFg;

  // ── Home header ──
  final Color homeHeaderBg;
  final Color homeHeaderText;
  final Color homeHeaderSubText;
  final Color homeStatusBg;
  final Color homeStatusDot;
  final Color homeOnPillBg;
  final Color homeOnPillText;

  // ─────────────────────────────────────────────
  //  Light values
  // ─────────────────────────────────────────────
  static const light = AppColors(
    brandPrimary:        _Palette.brand400,
    brandLight:          _Palette.brand50,
    brandDark:           _Palette.brand800,
    brandSurface:        _Palette.brand50,

    incomeText:          _Palette.brand800,
    incomeSurface:       _Palette.brand50,

    expenseText:         _Palette.red600,
    expenseSurface:      _Palette.red50,

    badgeNewText:        _Palette.brand800,
    badgeNewSurface:     _Palette.brand50,
    badgeDoneText:       _Palette.gray600,
    badgeDoneSurface:    _Palette.gray50,
    badgeCancelText:     _Palette.red600,
    badgeCancelSurface:  _Palette.red50,

    iconPetrolBg:        _Palette.amber50,
    iconPetrolFg:        _Palette.amber600,
    iconRepairBg:        _Palette.coral50,
    iconRepairFg:        _Palette.coral600,
    iconInsuranceBg:     _Palette.purple50,
    iconInsuranceFg:     _Palette.purple600,
    iconTripBg:          _Palette.brand50,
    iconTripFg:          _Palette.brand400,

    otpActiveBorder:     _Palette.brand400,
    otpActiveFill:       _Palette.brand50,
    otpActiveText:       _Palette.brand800,

    progressTrack:       _Palette.gray100,
    progressFill:        _Palette.brand400,

    toggleOnBg:          _Palette.brand400,
    toggleOffBg:         _Palette.gray200,
    toggleThumb:         _Palette.white,

    sheetHandle:         _Palette.gray200,

    profileBannerBg:     _Palette.brand400,
    profileBannerText:   _Palette.white,
    profileBannerSubText: Color(0xBFFFFFFF), // white 75%
    profileBannerLinkBg: Color(0x26FFFFFF), // white 15%

    statCardBg:          _Palette.gray50,
    statHighlight:       _Palette.brand400,

    photoSlotBg:         _Palette.brand50,
    photoSlotBorder:     _Palette.brand400,
    photoSlotIcon:       _Palette.brand400,

    dashedBorder:        _Palette.brand400,
    dashedText:          _Palette.brand400,

    destructive:         _Palette.red600,
    destructiveSurface:  _Palette.red50,

    infoTipBg:           _Palette.brand50,
    infoTipText:         _Palette.brand800,

    stepperActiveBg:     _Palette.brand400,
    stepperActiveIcon:   _Palette.white,
    stepperInactiveBg:   _Palette.white,
    stepperInactiveIcon: _Palette.gray400,

    divider:             _Palette.gray100,

    starColor:           _Palette.amber400,

    accentPurpleBg:      _Palette.purple50,
    accentPurpleFg:      _Palette.purple600,

    homeHeaderBg:        _Palette.brand400,
    homeHeaderText:      _Palette.white,
    homeHeaderSubText:   Color(0xBFFFFFFF),
    homeStatusBg:        Color(0x26FFFFFF),
    homeStatusDot:       _Palette.white,
    homeOnPillBg:        _Palette.white,
    homeOnPillText:      _Palette.brand400,
  );

  // ─────────────────────────────────────────────
  //  Dark values
  // ─────────────────────────────────────────────
  static const dark = AppColors(
    brandPrimary:        _Palette.brand200,
    brandLight:          _Palette.brand900,
    brandDark:           _Palette.brand100,
    brandSurface:        _Palette.brand900,

    incomeText:          _Palette.brand100,
    incomeSurface:       _Palette.brand900,

    expenseText:         _Palette.red200,
    expenseSurface:      _Palette.red800,

    badgeNewText:        _Palette.brand100,
    badgeNewSurface:     _Palette.brand900,
    badgeDoneText:       _Palette.gray200,
    badgeDoneSurface:    _Palette.gray800,
    badgeCancelText:     _Palette.red200,
    badgeCancelSurface:  _Palette.red800,

    iconPetrolBg:        Color(0xFF3A2A0A),
    iconPetrolFg:        _Palette.amber200,
    iconRepairBg:        Color(0xFF3B1608),
    iconRepairFg:        Color(0xFFF0997B),
    iconInsuranceBg:     Color(0xFF1E1A4A),
    iconInsuranceFg:     Color(0xFFAFA9EC),
    iconTripBg:          _Palette.brand900,
    iconTripFg:          _Palette.brand200,

    otpActiveBorder:     _Palette.brand200,
    otpActiveFill:       _Palette.brand900,
    otpActiveText:       _Palette.brand100,

    progressTrack:       _Palette.gray800,
    progressFill:        _Palette.brand200,

    toggleOnBg:          _Palette.brand400,
    toggleOffBg:         _Palette.gray600,
    toggleThumb:         _Palette.white,

    sheetHandle:         _Palette.gray600,

    profileBannerBg:     _Palette.brand600,
    profileBannerText:   _Palette.white,
    profileBannerSubText: Color(0xBFFFFFFF),
    profileBannerLinkBg: Color(0x26FFFFFF),

    statCardBg:          _Palette.gray900,
    statHighlight:       _Palette.brand200,

    photoSlotBg:         _Palette.brand900,
    photoSlotBorder:     _Palette.brand400,
    photoSlotIcon:       _Palette.brand200,

    dashedBorder:        _Palette.brand400,
    dashedText:          _Palette.brand200,

    destructive:         _Palette.red200,
    destructiveSurface:  _Palette.red800,

    infoTipBg:           _Palette.brand900,
    infoTipText:         _Palette.brand100,

    stepperActiveBg:     _Palette.brand400,
    stepperActiveIcon:   _Palette.white,
    stepperInactiveBg:   _Palette.gray800,
    stepperInactiveIcon: _Palette.gray200,

    divider:             _Palette.gray800,

    starColor:           _Palette.amber200,

    accentPurpleBg:      Color(0xFF1E1A4A),
    accentPurpleFg:      Color(0xFFAFA9EC),

    homeHeaderBg:        _Palette.brand600,
    homeHeaderText:      _Palette.white,
    homeHeaderSubText:   Color(0xBFFFFFFF),
    homeStatusBg:        Color(0x26FFFFFF),
    homeStatusDot:       _Palette.white,
    homeOnPillBg:        _Palette.white,
    homeOnPillText:      _Palette.brand600,
  );

  @override
  AppColors copyWith({
    Color? brandPrimary, Color? brandLight, Color? brandDark, Color? brandSurface,
    Color? incomeText, Color? incomeSurface,
    Color? expenseText, Color? expenseSurface,
    Color? badgeNewText, Color? badgeNewSurface,
    Color? badgeDoneText, Color? badgeDoneSurface,
    Color? badgeCancelText, Color? badgeCancelSurface,
    Color? iconPetrolBg, Color? iconPetrolFg,
    Color? iconRepairBg, Color? iconRepairFg,
    Color? iconInsuranceBg, Color? iconInsuranceFg,
    Color? iconTripBg, Color? iconTripFg,
    Color? otpActiveBorder, Color? otpActiveFill, Color? otpActiveText,
    Color? progressTrack, Color? progressFill,
    Color? toggleOnBg, Color? toggleOffBg, Color? toggleThumb,
    Color? sheetHandle,
    Color? profileBannerBg, Color? profileBannerText,
    Color? profileBannerSubText, Color? profileBannerLinkBg,
    Color? statCardBg, Color? statHighlight,
    Color? photoSlotBg, Color? photoSlotBorder, Color? photoSlotIcon,
    Color? dashedBorder, Color? dashedText,
    Color? destructive, Color? destructiveSurface,
    Color? infoTipBg, Color? infoTipText,
    Color? stepperActiveBg, Color? stepperActiveIcon,
    Color? stepperInactiveBg, Color? stepperInactiveIcon,
    Color? divider, Color? starColor,
    Color? accentPurpleBg, Color? accentPurpleFg,
    Color? homeHeaderBg, Color? homeHeaderText, Color? homeHeaderSubText,
    Color? homeStatusBg, Color? homeStatusDot,
    Color? homeOnPillBg, Color? homeOnPillText,
  }) {
    return AppColors(
      brandPrimary:        brandPrimary        ?? this.brandPrimary,
      brandLight:          brandLight          ?? this.brandLight,
      brandDark:           brandDark           ?? this.brandDark,
      brandSurface:        brandSurface        ?? this.brandSurface,
      incomeText:          incomeText          ?? this.incomeText,
      incomeSurface:       incomeSurface       ?? this.incomeSurface,
      expenseText:         expenseText         ?? this.expenseText,
      expenseSurface:      expenseSurface      ?? this.expenseSurface,
      badgeNewText:        badgeNewText        ?? this.badgeNewText,
      badgeNewSurface:     badgeNewSurface     ?? this.badgeNewSurface,
      badgeDoneText:       badgeDoneText       ?? this.badgeDoneText,
      badgeDoneSurface:    badgeDoneSurface    ?? this.badgeDoneSurface,
      badgeCancelText:     badgeCancelText     ?? this.badgeCancelText,
      badgeCancelSurface:  badgeCancelSurface  ?? this.badgeCancelSurface,
      iconPetrolBg:        iconPetrolBg        ?? this.iconPetrolBg,
      iconPetrolFg:        iconPetrolFg        ?? this.iconPetrolFg,
      iconRepairBg:        iconRepairBg        ?? this.iconRepairBg,
      iconRepairFg:        iconRepairFg        ?? this.iconRepairFg,
      iconInsuranceBg:     iconInsuranceBg     ?? this.iconInsuranceBg,
      iconInsuranceFg:     iconInsuranceFg     ?? this.iconInsuranceFg,
      iconTripBg:          iconTripBg          ?? this.iconTripBg,
      iconTripFg:          iconTripFg          ?? this.iconTripFg,
      otpActiveBorder:     otpActiveBorder     ?? this.otpActiveBorder,
      otpActiveFill:       otpActiveFill       ?? this.otpActiveFill,
      otpActiveText:       otpActiveText       ?? this.otpActiveText,
      progressTrack:       progressTrack       ?? this.progressTrack,
      progressFill:        progressFill        ?? this.progressFill,
      toggleOnBg:          toggleOnBg          ?? this.toggleOnBg,
      toggleOffBg:         toggleOffBg         ?? this.toggleOffBg,
      toggleThumb:         toggleThumb         ?? this.toggleThumb,
      sheetHandle:         sheetHandle         ?? this.sheetHandle,
      profileBannerBg:     profileBannerBg     ?? this.profileBannerBg,
      profileBannerText:   profileBannerText   ?? this.profileBannerText,
      profileBannerSubText:profileBannerSubText?? this.profileBannerSubText,
      profileBannerLinkBg: profileBannerLinkBg ?? this.profileBannerLinkBg,
      statCardBg:          statCardBg          ?? this.statCardBg,
      statHighlight:       statHighlight       ?? this.statHighlight,
      photoSlotBg:         photoSlotBg         ?? this.photoSlotBg,
      photoSlotBorder:     photoSlotBorder     ?? this.photoSlotBorder,
      photoSlotIcon:       photoSlotIcon       ?? this.photoSlotIcon,
      dashedBorder:        dashedBorder        ?? this.dashedBorder,
      dashedText:          dashedText          ?? this.dashedText,
      destructive:         destructive         ?? this.destructive,
      destructiveSurface:  destructiveSurface  ?? this.destructiveSurface,
      infoTipBg:           infoTipBg           ?? this.infoTipBg,
      infoTipText:         infoTipText         ?? this.infoTipText,
      stepperActiveBg:     stepperActiveBg     ?? this.stepperActiveBg,
      stepperActiveIcon:   stepperActiveIcon   ?? this.stepperActiveIcon,
      stepperInactiveBg:   stepperInactiveBg   ?? this.stepperInactiveBg,
      stepperInactiveIcon: stepperInactiveIcon ?? this.stepperInactiveIcon,
      divider:             divider             ?? this.divider,
      starColor:           starColor           ?? this.starColor,
      accentPurpleBg:      accentPurpleBg      ?? this.accentPurpleBg,
      accentPurpleFg:      accentPurpleFg      ?? this.accentPurpleFg,
      homeHeaderBg:        homeHeaderBg        ?? this.homeHeaderBg,
      homeHeaderText:      homeHeaderText      ?? this.homeHeaderText,
      homeHeaderSubText:   homeHeaderSubText   ?? this.homeHeaderSubText,
      homeStatusBg:        homeStatusBg        ?? this.homeStatusBg,
      homeStatusDot:       homeStatusDot       ?? this.homeStatusDot,
      homeOnPillBg:        homeOnPillBg        ?? this.homeOnPillBg,
      homeOnPillText:      homeOnPillText      ?? this.homeOnPillText,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      brandPrimary:        Color.lerp(brandPrimary,        other.brandPrimary,        t)!,
      brandLight:          Color.lerp(brandLight,          other.brandLight,          t)!,
      brandDark:           Color.lerp(brandDark,           other.brandDark,           t)!,
      brandSurface:        Color.lerp(brandSurface,        other.brandSurface,        t)!,
      incomeText:          Color.lerp(incomeText,          other.incomeText,          t)!,
      incomeSurface:       Color.lerp(incomeSurface,       other.incomeSurface,       t)!,
      expenseText:         Color.lerp(expenseText,         other.expenseText,         t)!,
      expenseSurface:      Color.lerp(expenseSurface,      other.expenseSurface,      t)!,
      badgeNewText:        Color.lerp(badgeNewText,        other.badgeNewText,        t)!,
      badgeNewSurface:     Color.lerp(badgeNewSurface,     other.badgeNewSurface,     t)!,
      badgeDoneText:       Color.lerp(badgeDoneText,       other.badgeDoneText,       t)!,
      badgeDoneSurface:    Color.lerp(badgeDoneSurface,    other.badgeDoneSurface,    t)!,
      badgeCancelText:     Color.lerp(badgeCancelText,     other.badgeCancelText,     t)!,
      badgeCancelSurface:  Color.lerp(badgeCancelSurface,  other.badgeCancelSurface,  t)!,
      iconPetrolBg:        Color.lerp(iconPetrolBg,        other.iconPetrolBg,        t)!,
      iconPetrolFg:        Color.lerp(iconPetrolFg,        other.iconPetrolFg,        t)!,
      iconRepairBg:        Color.lerp(iconRepairBg,        other.iconRepairBg,        t)!,
      iconRepairFg:        Color.lerp(iconRepairFg,        other.iconRepairFg,        t)!,
      iconInsuranceBg:     Color.lerp(iconInsuranceBg,     other.iconInsuranceBg,     t)!,
      iconInsuranceFg:     Color.lerp(iconInsuranceFg,     other.iconInsuranceFg,     t)!,
      iconTripBg:          Color.lerp(iconTripBg,          other.iconTripBg,          t)!,
      iconTripFg:          Color.lerp(iconTripFg,          other.iconTripFg,          t)!,
      otpActiveBorder:     Color.lerp(otpActiveBorder,     other.otpActiveBorder,     t)!,
      otpActiveFill:       Color.lerp(otpActiveFill,       other.otpActiveFill,       t)!,
      otpActiveText:       Color.lerp(otpActiveText,       other.otpActiveText,       t)!,
      progressTrack:       Color.lerp(progressTrack,       other.progressTrack,       t)!,
      progressFill:        Color.lerp(progressFill,        other.progressFill,        t)!,
      toggleOnBg:          Color.lerp(toggleOnBg,          other.toggleOnBg,          t)!,
      toggleOffBg:         Color.lerp(toggleOffBg,         other.toggleOffBg,         t)!,
      toggleThumb:         Color.lerp(toggleThumb,         other.toggleThumb,         t)!,
      sheetHandle:         Color.lerp(sheetHandle,         other.sheetHandle,         t)!,
      profileBannerBg:     Color.lerp(profileBannerBg,     other.profileBannerBg,     t)!,
      profileBannerText:   Color.lerp(profileBannerText,   other.profileBannerText,   t)!,
      profileBannerSubText:Color.lerp(profileBannerSubText,other.profileBannerSubText,t)!,
      profileBannerLinkBg: Color.lerp(profileBannerLinkBg, other.profileBannerLinkBg, t)!,
      statCardBg:          Color.lerp(statCardBg,          other.statCardBg,          t)!,
      statHighlight:       Color.lerp(statHighlight,       other.statHighlight,       t)!,
      photoSlotBg:         Color.lerp(photoSlotBg,         other.photoSlotBg,         t)!,
      photoSlotBorder:     Color.lerp(photoSlotBorder,     other.photoSlotBorder,     t)!,
      photoSlotIcon:       Color.lerp(photoSlotIcon,       other.photoSlotIcon,       t)!,
      dashedBorder:        Color.lerp(dashedBorder,        other.dashedBorder,        t)!,
      dashedText:          Color.lerp(dashedText,          other.dashedText,          t)!,
      destructive:         Color.lerp(destructive,         other.destructive,         t)!,
      destructiveSurface:  Color.lerp(destructiveSurface,  other.destructiveSurface,  t)!,
      infoTipBg:           Color.lerp(infoTipBg,           other.infoTipBg,           t)!,
      infoTipText:         Color.lerp(infoTipText,         other.infoTipText,         t)!,
      stepperActiveBg:     Color.lerp(stepperActiveBg,     other.stepperActiveBg,     t)!,
      stepperActiveIcon:   Color.lerp(stepperActiveIcon,   other.stepperActiveIcon,   t)!,
      stepperInactiveBg:   Color.lerp(stepperInactiveBg,   other.stepperInactiveBg,   t)!,
      stepperInactiveIcon: Color.lerp(stepperInactiveIcon, other.stepperInactiveIcon, t)!,
      divider:             Color.lerp(divider,             other.divider,             t)!,
      starColor:           Color.lerp(starColor,           other.starColor,           t)!,
      accentPurpleBg:      Color.lerp(accentPurpleBg,      other.accentPurpleBg,      t)!,
      accentPurpleFg:      Color.lerp(accentPurpleFg,      other.accentPurpleFg,      t)!,
      homeHeaderBg:        Color.lerp(homeHeaderBg,        other.homeHeaderBg,        t)!,
      homeHeaderText:      Color.lerp(homeHeaderText,      other.homeHeaderText,      t)!,
      homeHeaderSubText:   Color.lerp(homeHeaderSubText,   other.homeHeaderSubText,   t)!,
      homeStatusBg:        Color.lerp(homeStatusBg,        other.homeStatusBg,        t)!,
      homeStatusDot:       Color.lerp(homeStatusDot,       other.homeStatusDot,       t)!,
      homeOnPillBg:        Color.lerp(homeOnPillBg,        other.homeOnPillBg,        t)!,
      homeOnPillText:      Color.lerp(homeOnPillText,      other.homeOnPillText,      t)!,
    );
  }
}

// ══════════════════════════════════════════════
//  TEXT STYLES
// ══════════════════════════════════════════════
class AppTextStyles {
  AppTextStyles._();

  // Font family — use system default (Roboto on Android / SF Pro on iOS)
  static const String _font = 'Poppins'; // swap to your preferred font or remove for system

  // ── Display / Hero ──
  static const TextStyle appName = TextStyle(
    fontFamily: _font,
    fontSize: 22,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.3,
  );

  // ── Headings ──
  static const TextStyle h1 = TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w500, letterSpacing: -0.2);
  static const TextStyle h2 = TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w500);
  static const TextStyle h3 = TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500);

  // ── Body ──
  static const TextStyle bodyLg  = TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w400, height: 1.6);
  static const TextStyle bodyMd  = TextStyle(fontFamily: _font, fontSize: 13, fontWeight: FontWeight.w400, height: 1.5);
  static const TextStyle bodySm  = TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w400, height: 1.5);
  static const TextStyle bodyXs  = TextStyle(fontFamily: _font, fontSize: 11, fontWeight: FontWeight.w400, height: 1.4);

  // ── Labels (for field labels, section titles) ──
  static const TextStyle labelMd  = TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w500);
  static const TextStyle labelSm  = TextStyle(fontFamily: _font, fontSize: 11, fontWeight: FontWeight.w500);
  static const TextStyle labelXs  = TextStyle(fontFamily: _font, fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0.3);

  // ── Numeric / Amount ──
  static const TextStyle amountLg = TextStyle(fontFamily: _font, fontSize: 22, fontWeight: FontWeight.w500);
  static const TextStyle amountMd = TextStyle(fontFamily: _font, fontSize: 18, fontWeight: FontWeight.w500);
  static const TextStyle amountSm = TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500);

  // ── Caption / Hint ──
  static const TextStyle caption = TextStyle(fontFamily: _font, fontSize: 10, fontWeight: FontWeight.w400, height: 1.4);

  // ── Button ──
  static const TextStyle button  = TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.2);
  static const TextStyle buttonSm = TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w500);

  // ── OTP box ──
  static const TextStyle otpDigit = TextStyle(fontFamily: _font, fontSize: 22, fontWeight: FontWeight.w500);

  // ── Badge ──
  static const TextStyle badge = TextStyle(fontFamily: _font, fontSize: 10, fontWeight: FontWeight.w500);

  // ── Chip ──
  static const TextStyle chip = TextStyle(fontFamily: _font, fontSize: 11, fontWeight: FontWeight.w500);

  // ── Nav label ──
  static const TextStyle navLabel = TextStyle(fontFamily: _font, fontSize: 10, fontWeight: FontWeight.w400);

  // ── Pricing ──
  static const TextStyle priceStepper = TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w500);
}

// ══════════════════════════════════════════════
//  THEME DATA
// ══════════════════════════════════════════════
class AppTheme {
  AppTheme._();

  // ── Shared input decoration ──
  static InputDecorationTheme _inputDecoration(ColorScheme cs) =>
    InputDecorationTheme(
      filled: true,
      fillColor: cs.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: cs.outlineVariant, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: cs.outlineVariant, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: cs.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: cs.error, width: 1),
      ),
      hintStyle: TextStyle(
        fontSize: 13,
        color: cs.onSurface.withOpacity(0.4),
        fontWeight: FontWeight.w400,
      ),
      labelStyle: TextStyle(fontSize: 12, color: cs.onSurface.withOpacity(0.6)),
    );

  // ─────────────────────────────────────────────
  //  LIGHT THEME
  // ─────────────────────────────────────────────
  static ThemeData get light {
    const cs = ColorScheme(
      brightness:          Brightness.light,
      // Brand
      primary:             _Palette.brand400,
      onPrimary:           _Palette.white,
      primaryContainer:    _Palette.brand50,
      onPrimaryContainer:  _Palette.brand800,
      // Secondary (used for chips, toggles)
      secondary:           _Palette.brand600,
      onSecondary:         _Palette.white,
      secondaryContainer:  _Palette.brand50,
      onSecondaryContainer:_Palette.brand900,
      // Tertiary (purple accent)
      tertiary:            _Palette.purple600,
      onTertiary:          _Palette.white,
      tertiaryContainer:   _Palette.purple50,
      onTertiaryContainer: _Palette.purple800,
      // Error
      error:               _Palette.red400,
      onError:             _Palette.white,
      errorContainer:      _Palette.red50,
      onErrorContainer:    _Palette.red800,
      // Surfaces
      surface:             _Palette.white,
      onSurface:           _Palette.black,
      surfaceContainerHighest: Color(0xFFF1EFE8), // gray50
      surfaceContainerHigh:    Color(0xFFE8E6DF),
      surfaceContainer:        Color(0xFFF5F4F0),
      surfaceContainerLow:     Color(0xFFF8F7F5),
      surfaceContainerLowest:  _Palette.white,
      onSurfaceVariant:    _Palette.gray600,
      // Outline
      outline:             _Palette.gray200,
      outlineVariant:      _Palette.gray100,
      // Misc
      shadow:              _Palette.black,
      scrim:               _Palette.black,
      inverseSurface:      _Palette.gray900,
      onInverseSurface:    _Palette.white,
      inversePrimary:      _Palette.brand200,
    );

    return ThemeData(
      useMaterial3:    true,
      colorScheme:     cs,
      extensions:      [AppColors.light],

      // ── Typography ──
      textTheme: TextTheme(
        displayLarge:  AppTextStyles.h1.copyWith(color: cs.onSurface),
        displayMedium: AppTextStyles.h2.copyWith(color: cs.onSurface),
        displaySmall:  AppTextStyles.h3.copyWith(color: cs.onSurface),
        headlineLarge: AppTextStyles.h1.copyWith(color: cs.onSurface),
        headlineMedium:AppTextStyles.h2.copyWith(color: cs.onSurface),
        headlineSmall: AppTextStyles.h3.copyWith(color: cs.onSurface),
        titleLarge:    AppTextStyles.h2.copyWith(color: cs.onSurface),
        titleMedium:   AppTextStyles.h3.copyWith(color: cs.onSurface),
        titleSmall:    AppTextStyles.labelMd.copyWith(color: cs.onSurface),
        bodyLarge:     AppTextStyles.bodyLg.copyWith(color: cs.onSurface),
        bodyMedium:    AppTextStyles.bodyMd.copyWith(color: cs.onSurface),
        bodySmall:     AppTextStyles.bodySm.copyWith(color: cs.onSurfaceVariant),
        labelLarge:    AppTextStyles.labelMd.copyWith(color: cs.onSurface),
        labelMedium:   AppTextStyles.labelSm.copyWith(color: cs.onSurface),
        labelSmall:    AppTextStyles.labelXs.copyWith(color: cs.onSurfaceVariant),
      ),

      // ── Scaffold ──
      scaffoldBackgroundColor: cs.surface,

      // ── AppBar ──
      appBarTheme: AppBarTheme(
        backgroundColor:  cs.surface,
        foregroundColor:  cs.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation:        0,
        centerTitle:      false,
        titleTextStyle:   AppTextStyles.h2.copyWith(color: cs.onSurface),
        iconTheme:        IconThemeData(color: cs.onSurfaceVariant, size: 22),
      ),

      // ── Bottom Nav Bar ──
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:      cs.surface,
        selectedItemColor:    cs.primary,
        unselectedItemColor:  cs.onSurfaceVariant,
        showUnselectedLabels: true,
        type:                 BottomNavigationBarType.fixed,
        elevation:            0,
        selectedLabelStyle:   AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w500),
        unselectedLabelStyle: AppTextStyles.navLabel,
      ),

      // ── Elevated Button (primary CTA) ──
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:  cs.primary,
          foregroundColor:  cs.onPrimary,
          minimumSize:      const Size.fromHeight(48),
          shape:            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation:        0,
          textStyle:        AppTextStyles.button,
          padding:          const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        ),
      ),

      // ── Outlined Button (secondary) ──
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: cs.primary,
          side:            BorderSide(color: cs.primary, width: 1),
          minimumSize:     const Size.fromHeight(48),
          shape:           RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle:       AppTextStyles.button,
        ),
      ),

      // ── Text Button ──
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cs.primary,
          textStyle:       AppTextStyles.buttonSm,
        ),
      ),

      // ── Input ──
      inputDecorationTheme: _inputDecoration(cs),

      // ── Card ──
      cardTheme: CardThemeData(
        color:        cs.surface,
        elevation:    0,
        margin:       EdgeInsets.zero,
        shape:        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side:         BorderSide(color: cs.outlineVariant, width: 0.5),
        ),
      ),

      // ── Chip ──
      chipTheme: ChipThemeData(
        backgroundColor:        cs.surfaceContainerHighest,
        selectedColor:          cs.primaryContainer,
        labelStyle:             AppTextStyles.chip.copyWith(color: cs.onSurfaceVariant),
        secondaryLabelStyle:    AppTextStyles.chip.copyWith(color: cs.onPrimaryContainer),
        side:                   BorderSide(color: cs.outlineVariant, width: 0.5),
        shape:                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding:                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        showCheckmark:          false,
      ),

      // ── Divider ──
      dividerTheme:const DividerThemeData(
        color:     _Palette.gray100,
        thickness: 0.5,
        space:     16,
      ),

      // ── Bottom Sheet ──
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor:    _Palette.white,
        shape:              RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation:          0,
        showDragHandle:     true,
        dragHandleColor:    _Palette.gray200,
        dragHandleSize:     Size(40, 4),
      ),

      // ── Switch (toggle) ──
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? _Palette.white : _Palette.white),
        trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? _Palette.brand400 : _Palette.gray200),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),

      // ── Progress Indicator ──
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color:            _Palette.brand400,
        linearTrackColor: _Palette.gray100,
        linearMinHeight:  4,
      ),

      // ── Snack Bar ──
      snackBarTheme: SnackBarThemeData(
        backgroundColor:   cs.inverseSurface,
        contentTextStyle:  AppTextStyles.bodySm.copyWith(color: cs.onInverseSurface),
        behavior:          SnackBarBehavior.floating,
        shape:             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      // ── List Tile ──
      listTileTheme: ListTileThemeData(
        contentPadding:  const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        iconColor:       cs.onSurfaceVariant,
        titleTextStyle:  AppTextStyles.bodySm.copyWith(color: cs.onSurface),
        subtitleTextStyle: AppTextStyles.caption.copyWith(color: cs.onSurfaceVariant),
        minVerticalPadding: 10,
      ),

      // ── Icon ──
      iconTheme: IconThemeData(color: cs.onSurface, size: 22),
    );
  }

  // ─────────────────────────────────────────────
  //  DARK THEME
  // ─────────────────────────────────────────────
  static ThemeData get dark {
    const cs = ColorScheme(
      brightness:          Brightness.dark,
      primary:             _Palette.brand200,
      onPrimary:           _Palette.brand900,
      primaryContainer:    _Palette.brand800,
      onPrimaryContainer:  _Palette.brand100,
      secondary:           _Palette.brand200,
      onSecondary:         _Palette.brand900,
      secondaryContainer:  _Palette.brand800,
      onSecondaryContainer:_Palette.brand50,
      tertiary:            Color(0xFFAFA9EC), // purple200
      onTertiary:          Color(0xFF26215C),
      tertiaryContainer:   Color(0xFF1E1A4A),
      onTertiaryContainer: Color(0xFFCECBF6),
      error:               _Palette.red200,
      onError:             _Palette.red800,
      errorContainer:      _Palette.red800,
      onErrorContainer:    _Palette.red50,
      surface:             Color(0xFF111210),
      onSurface:           Color(0xFFE8E6DF),
      surfaceContainerHighest: Color(0xFF1E1F1C),
      surfaceContainerHigh:    Color(0xFF252623),
      surfaceContainer:        Color(0xFF1A1B18),
      surfaceContainerLow:     Color(0xFF161713),
      surfaceContainerLowest:  Color(0xFF0D0E0C),
      onSurfaceVariant:    _Palette.gray200,
      outline:             _Palette.gray600,
      outlineVariant:      _Palette.gray800,
      shadow:              _Palette.black,
      scrim:               _Palette.black,
      inverseSurface:      _Palette.gray50,
      onInverseSurface:    _Palette.gray900,
      inversePrimary:      _Palette.brand400,
    );

    return ThemeData(
      useMaterial3:    true,
      colorScheme:     cs,
      extensions:    const  [AppColors.dark],

      textTheme: TextTheme(
        displayLarge:  AppTextStyles.h1.copyWith(color: cs.onSurface),
        displayMedium: AppTextStyles.h2.copyWith(color: cs.onSurface),
        displaySmall:  AppTextStyles.h3.copyWith(color: cs.onSurface),
        headlineLarge: AppTextStyles.h1.copyWith(color: cs.onSurface),
        headlineMedium:AppTextStyles.h2.copyWith(color: cs.onSurface),
        headlineSmall: AppTextStyles.h3.copyWith(color: cs.onSurface),
        titleLarge:    AppTextStyles.h2.copyWith(color: cs.onSurface),
        titleMedium:   AppTextStyles.h3.copyWith(color: cs.onSurface),
        titleSmall:    AppTextStyles.labelMd.copyWith(color: cs.onSurface),
        bodyLarge:     AppTextStyles.bodyLg.copyWith(color: cs.onSurface),
        bodyMedium:    AppTextStyles.bodyMd.copyWith(color: cs.onSurface),
        bodySmall:     AppTextStyles.bodySm.copyWith(color: cs.onSurfaceVariant),
        labelLarge:    AppTextStyles.labelMd.copyWith(color: cs.onSurface),
        labelMedium:   AppTextStyles.labelSm.copyWith(color: cs.onSurface),
        labelSmall:    AppTextStyles.labelXs.copyWith(color: cs.onSurfaceVariant),
      ),

      scaffoldBackgroundColor: cs.surface,

      appBarTheme: AppBarTheme(
        backgroundColor:  cs.surface,
        foregroundColor:  cs.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation:        0,
        centerTitle:      false,
        titleTextStyle:   AppTextStyles.h2.copyWith(color: cs.onSurface),
        iconTheme:        IconThemeData(color: cs.onSurfaceVariant, size: 22),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:      cs.surface,
        selectedItemColor:    cs.primary,
        unselectedItemColor:  cs.onSurfaceVariant,
        showUnselectedLabels: true,
        type:                 BottomNavigationBarType.fixed,
        elevation:            0,
        selectedLabelStyle:   AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w500),
        unselectedLabelStyle: AppTextStyles.navLabel,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:  cs.primary,
          foregroundColor:  cs.onPrimary,
          minimumSize:      const Size.fromHeight(48),
          shape:            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation:        0,
          textStyle:        AppTextStyles.button,
          padding:          const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: cs.primary,
          side:            BorderSide(color: cs.primary, width: 1),
          minimumSize:     const Size.fromHeight(48),
          shape:           RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle:       AppTextStyles.button,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cs.primary,
          textStyle:       AppTextStyles.buttonSm,
        ),
      ),

      inputDecorationTheme: _inputDecoration(cs),

      cardTheme: CardThemeData(
        color:     cs.surfaceContainerHigh,
        elevation: 0,
        margin:    EdgeInsets.zero,
        shape:     RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side:         BorderSide(color: cs.outlineVariant, width: 0.5),
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor:      cs.surfaceContainerHighest,
        selectedColor:        cs.primaryContainer,
        labelStyle:           AppTextStyles.chip.copyWith(color: cs.onSurfaceVariant),
        secondaryLabelStyle:  AppTextStyles.chip.copyWith(color: cs.onPrimaryContainer),
        side:                 BorderSide(color: cs.outlineVariant, width: 0.5),
        shape:                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding:              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        showCheckmark:        false,
      ),

      dividerTheme: DividerThemeData(
        color:     cs.outlineVariant,
        thickness: 0.5,
        space:     16,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor:  cs.surfaceContainer,
        shape:            const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation:        0,
        showDragHandle:   true,
        dragHandleColor:  cs.outline,
        dragHandleSize:   const Size(40, 4),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(_Palette.white),
        trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? _Palette.brand400 : _Palette.gray600),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color:            cs.primary,
        linearTrackColor: cs.outlineVariant,
        linearMinHeight:  4,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor:  cs.inverseSurface,
        contentTextStyle: AppTextStyles.bodySm.copyWith(color: cs.onInverseSurface),
        behavior:         SnackBarBehavior.floating,
        shape:            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      listTileTheme: ListTileThemeData(
        contentPadding:    const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        iconColor:         cs.onSurfaceVariant,
        titleTextStyle:    AppTextStyles.bodySm.copyWith(color: cs.onSurface),
        subtitleTextStyle: AppTextStyles.caption.copyWith(color: cs.onSurfaceVariant),
        minVerticalPadding: 10,
      ),

      iconTheme: IconThemeData(color: cs.onSurface, size: 22),
    );
  }
}

// ══════════════════════════════════════════════
//  USAGE REFERENCE
// ══════════════════════════════════════════════
//
//  1. In main.dart:
//     MaterialApp(
//       theme:      AppTheme.light,
//       darkTheme:  AppTheme.dark,
//       themeMode:  ThemeMode.system,
//     )
//
//  2. ColorScheme colors (standard Material slots):
//     final cs = Theme.of(context).colorScheme;
//     cs.primary          → brand green (buttons, active icons)
//     cs.onPrimary        → white (text on green)
//     cs.primaryContainer → brand50 (light green surface)
//     cs.error            → red (cancel, delete)
//     cs.surface          → page background
//     cs.surfaceContainerHighest → card / field background
//     cs.onSurface        → primary text
//     cs.onSurfaceVariant → secondary / muted text
//     cs.outline          → border color
//     cs.outlineVariant   → subtle dividers
//
//  3. Custom AppColors (everything else):
//     final ac = Theme.of(context).extension<AppColors>()!;
//
//     // Income / Expense amounts
//     Text('₹5,500', style: TextStyle(color: ac.incomeText))
//     Text('−₹2,400', style: TextStyle(color: ac.expenseText))
//
//     // Booking badge
//     Container(color: ac.badgeNewSurface, child: Text('New', style: TextStyle(color: ac.badgeNewText)))
//
//     // Expense category icon
//     CircleAvatar(backgroundColor: ac.iconPetrolBg, child: Icon(Icons.local_gas_station, color: ac.iconPetrolFg))
//
//     // OTP active box
//     DecoratedBox(decoration: BoxDecoration(color: ac.otpActiveFill, border: Border.all(color: ac.otpActiveBorder)))
//
//     // Photo upload slot
//     DashedBorder(color: ac.photoSlotBorder) → Container(color: ac.photoSlotBg, child: Icon(color: ac.photoSlotIcon))
//
//     // Home header
//     Container(color: ac.homeHeaderBg, child: Text('Ramesh', style: TextStyle(color: ac.homeHeaderText)))
//
//  4. Text styles:
//     AppTextStyles.h2
//     AppTextStyles.bodyMd
//     AppTextStyles.amountLg
//     AppTextStyles.badge
//     AppTextStyles.caption
//     // Always copyWith(color: ...) from theme — never hardcode color in TextStyle