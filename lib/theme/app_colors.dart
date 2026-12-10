import 'package:flutter/material.dart';

/// 康途品牌色彩系统 v1.5.2 —— 令牌单一依据见品牌规范 §06。
///
/// 浅色：场 #EEF9F7 · 白 #FFFFFF · 墨 #0C2F2C · 治愈青 #00B5AD · 活力橙 #FF8C42
/// 深色：场 #0B2321 · 薄雾 #E8F4F2 · 提亮青 #2CD4C9 · 提亮橙 #FFA061
/// AMOLED：真黑 #000000 · 文字上限 #E8F4F2（绝不用 #FFFFFF）
///
/// 字段结构保持不变，仅为规范色值重着色，不影响任何功能与布局。
@immutable
class GymColors extends ThemeExtension<GymColors> {
  const GymColors({
    required this.pageBg,
    required this.bg,
    required this.bgRaised,
    required this.bgRaised2,
    required this.border,
    required this.navBg,
    required this.text,
    required this.textSecondary,
    required this.textTertiary,
    required this.ember,
    required this.emberDeep,
    required this.onEmber,
    required this.emberSoft,
    required this.emberShadow,
    required this.accent,
    required this.accentSoft,
    required this.brass,
    required this.sage,
    required this.sageSoft,
    required this.mutedFill,
    required this.heatEmpty,
    required this.info,
    required this.warn,
    required this.danger,
  });

  final Color pageBg;
  final Color bg;
  final Color bgRaised;
  final Color bgRaised2;
  final Color border;
  final Color navBg;
  final Color text;
  final Color textSecondary;
  final Color textTertiary;
  final Color ember;
  final Color emberDeep;
  final Color onEmber;
  final Color emberSoft;
  final Color emberShadow;
  final Color accent;
  final Color accentSoft;
  final Color brass;
  final Color sage;
  final Color sageSoft;
  final Color mutedFill;
  final Color heatEmpty;
  final Color info;
  final Color warn;
  final Color danger;

  /// 深色档：深青墨场 #0B2321，薄雾文字 #E8F4F2，提亮青橙。
  static const dark = GymColors(
    pageBg: Color(0xFF0B2321),
    bg: Color(0xFF0B2321),
    bgRaised: Color(0xFF163C38),
    bgRaised2: Color(0xFF244F4A),
    border: Color(0xFF2F6A61),
    navBg: Color(0xF00B2321),
    text: Color(0xFFE8F4F2),
    textSecondary: Color(0xFF9FBDB8),
    textTertiary: Color(0xFF7BAFA7),
    ember: Color(0xFF2CD4C9),
    emberDeep: Color(0xFF7BEDE4),
    onEmber: Color(0xFF0B2321),
    emberSoft: Color(0x292CD4C9),
    emberShadow: Color(0x80000000),
    accent: Color(0xFFFFA061),
    accentSoft: Color(0x29FFA061),
    brass: Color(0xFFFFC49B),
    sage: Color(0xFF4ADE9E),
    sageSoft: Color(0x294ADE9E),
    mutedFill: Color(0xFF163C38),
    heatEmpty: Color(0xFF0B3D39),
    info: Color(0xFF7BEDE4),
    warn: Color(0xFFF5C451),
    danger: Color(0xFFFF8078),
  );

  /// AMOLED 档：真黑场 #000000，文字上限 #E8F4F2（禁用纯白）。
  static const amoled = GymColors(
    pageBg: Color(0xFF000000),
    bg: Color(0xFF000000),
    bgRaised: Color(0xFF0B2321),
    bgRaised2: Color(0xFF163C38),
    border: Color(0xFF2F6A61),
    navBg: Color(0xE6000000),
    text: Color(0xFFE8F4F2),
    textSecondary: Color(0xFF9FBDB8),
    textTertiary: Color(0xFF7BAFA7),
    ember: Color(0xFF2CD4C9),
    emberDeep: Color(0xFF7BEDE4),
    onEmber: Color(0xFF000000),
    emberSoft: Color(0x292CD4C9),
    emberShadow: Color(0x80000000),
    accent: Color(0xFFFFA061),
    accentSoft: Color(0x29FFA061),
    brass: Color(0xFFFFC49B),
    sage: Color(0xFF4ADE9E),
    sageSoft: Color(0x294ADE9E),
    mutedFill: Color(0xFF0B2321),
    heatEmpty: Color(0xFF0B3D39),
    info: Color(0xFF7BEDE4),
    warn: Color(0xFFF5C451),
    danger: Color(0xFFFF8078),
  );

  /// 浅色档（默认场）：浅薄荷 #EEF9F7，绝不使用纯白作背景场。
  static const light = GymColors(
    pageBg: Color(0xFFEEF9F7),
    bg: Color(0xFFEEF9F7),
    bgRaised: Color(0xFFFFFFFF),
    bgRaised2: Color(0xFFE9F8F5),
    border: Color(0xFFBCD5D0),
    navBg: Color(0xF2EEF9F7),
    text: Color(0xFF0C2F2C),
    textSecondary: Color(0xFF5B7B77),
    textTertiary: Color(0xFF7BAFA7),
    ember: Color(0xFF00B5AD),
    emberDeep: Color(0xFF007C76),
    onEmber: Color(0xFFFFFFFF),
    emberSoft: Color(0x1F00B5AD),
    emberShadow: Color(0x1F0C2F2C),
    accent: Color(0xFFFF8C42),
    accentSoft: Color(0x1FFF8C42),
    brass: Color(0xFFA94B10),
    sage: Color(0xFF1B9E6B),
    sageSoft: Color(0x1F1B9E6B),
    mutedFill: Color(0xFFCBECE6),
    heatEmpty: Color(0xFFE9F8F5),
    info: Color(0xFF007C76),
    warn: Color(0xFFC98A12),
    danger: Color(0xFFD2413A),
  );

  @override
  GymColors copyWith({
    Color? pageBg,
    Color? bg,
    Color? bgRaised,
    Color? bgRaised2,
    Color? border,
    Color? navBg,
    Color? text,
    Color? textSecondary,
    Color? textTertiary,
    Color? ember,
    Color? emberDeep,
    Color? onEmber,
    Color? emberSoft,
    Color? emberShadow,
    Color? accent,
    Color? accentSoft,
    Color? brass,
    Color? sage,
    Color? sageSoft,
    Color? mutedFill,
    Color? heatEmpty,
    Color? info,
    Color? warn,
    Color? danger,
  }) {
    return GymColors(
      pageBg: pageBg ?? this.pageBg,
      bg: bg ?? this.bg,
      bgRaised: bgRaised ?? this.bgRaised,
      bgRaised2: bgRaised2 ?? this.bgRaised2,
      border: border ?? this.border,
      navBg: navBg ?? this.navBg,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      ember: ember ?? this.ember,
      emberDeep: emberDeep ?? this.emberDeep,
      onEmber: onEmber ?? this.onEmber,
      emberSoft: emberSoft ?? this.emberSoft,
      emberShadow: emberShadow ?? this.emberShadow,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      brass: brass ?? this.brass,
      sage: sage ?? this.sage,
      sageSoft: sageSoft ?? this.sageSoft,
      mutedFill: mutedFill ?? this.mutedFill,
      heatEmpty: heatEmpty ?? this.heatEmpty,
      info: info ?? this.info,
      warn: warn ?? this.warn,
      danger: danger ?? this.danger,
    );
  }

  @override
  GymColors lerp(GymColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return GymColors(
      pageBg: c(pageBg, other.pageBg),
      bg: c(bg, other.bg),
      bgRaised: c(bgRaised, other.bgRaised),
      bgRaised2: c(bgRaised2, other.bgRaised2),
      border: c(border, other.border),
      navBg: c(navBg, other.navBg),
      text: c(text, other.text),
      textSecondary: c(textSecondary, other.textSecondary),
      textTertiary: c(textTertiary, other.textTertiary),
      ember: c(ember, other.ember),
      emberDeep: c(emberDeep, other.emberDeep),
      onEmber: c(onEmber, other.onEmber),
      emberSoft: c(emberSoft, other.emberSoft),
      emberShadow: c(emberShadow, other.emberShadow),
      accent: c(accent, other.accent),
      accentSoft: c(accentSoft, other.accentSoft),
      brass: c(brass, other.brass),
      sage: c(sage, other.sage),
      sageSoft: c(sageSoft, other.sageSoft),
      mutedFill: c(mutedFill, other.mutedFill),
      heatEmpty: c(heatEmpty, other.heatEmpty),
      info: c(info, other.info),
      warn: c(warn, other.warn),
      danger: c(danger, other.danger),
    );
  }
}

extension GymColorsX on BuildContext {
  GymColors get gc => Theme.of(this).extension<GymColors>()!;
}
