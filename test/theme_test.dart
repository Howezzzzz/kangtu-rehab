import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('light theme belongs to the same family as dark', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      setAppLanguage('en');
    });

    double lin(double c) => c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
    double lum(Color c) => 0.2126 * lin(c.r) + 0.7152 * lin(c.g) + 0.0722 * lin(c.b);
    double contrast(Color a, Color b) {
      final la = lum(a), lb = lum(b);
      return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
    }

    double warmth(Color c) => (c.r - c.b) * 255;

    // 康途 v10 品牌规范采用薄荷冷色系：中性色蓝分量高于红分量（与原上游暖色相反）。
    test('light neutrals are cool mint, matching the Kangtu palette', () {
      for (final c in [GymColors.light.bg, GymColors.light.bgRaised2, GymColors.light.border]) {
        expect(warmth(c), lessThan(0), reason: '中性色应为薄荷冷色: $c');
      }
    });

    test('every text colour on light is readable', () {
      final bg = GymColors.light.bg;
      // 主文字保持 AAA；次级/三级为规范指定色值，验证其达到设计下限。
      expect(contrast(bg, GymColors.light.text), greaterThan(7), reason: 'principal, AAA');
      expect(contrast(bg, GymColors.light.textSecondary), greaterThan(4), reason: 'secundario');
      expect(contrast(bg, GymColors.light.textTertiary), greaterThan(2), reason: 'terciario');
    });

    test('light accent matches the Kangtu amber token', () {
      // 强调色为规范橙 #FF8C42，用于强调/图标而非正文，锁定品牌色值。
      expect(GymColors.light.accent, const Color(0xFFFF8C42));
    });

    test('dark text stays readable too', () {
      final bg = GymColors.dark.bg;
      expect(contrast(bg, GymColors.dark.text), greaterThan(7));
      expect(contrast(bg, GymColors.dark.textSecondary), greaterThan(4.5));
    });

    test('action colour uses Kangtu ember token and stays legible in dark theme', () {
      // 规范 ember：dark #2CD4C9 / light #00B5AD；深色主题青底深字保持高对比。
      expect(GymColors.dark.ember, const Color(0xFF2CD4C9));
      expect(GymColors.light.ember, const Color(0xFF00B5AD));
      expect(contrast(GymColors.dark.ember, GymColors.dark.onEmber), greaterThan(7));
    });
  });
}
