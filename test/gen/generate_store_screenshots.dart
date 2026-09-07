// Renders phone-resolution PNGs of the real screens for the Play Store listing.
//
// Run each test in ITS OWN process (two RepaintBoundary.toImage() in one
// process hang the second on this machine):
//
//   flutter test test/gen/generate_store_screenshots.dart --plain-name "01 library"
//   flutter test test/gen/generate_store_screenshots.dart --plain-name "02 aarti"
//   flutter test test/gen/generate_store_screenshots.dart --plain-name "03 about"
//   flutter test test/gen/generate_store_screenshots.dart --plain-name "04 splash"
//
// A "test timed out" AFTER the PNG is written is a harmless teardown hang here —
// check the file, not the exit code.
//
// Output: store/screenshots/*.png — 1080 x 2160 (2:1, within Play's limits).

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart' show FontLoader, rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svant/core/brand/svant_brand.dart';
import 'package:svant/core/theme/app_theme.dart';
import 'package:svant/features/about/presentation/about_screen.dart';
import 'package:svant/features/aarti/presentation/aarti_detail_screen.dart';
import 'package:svant/features/favorites/application/favorites_controller.dart';
import 'package:svant/features/home/presentation/home_shell.dart';
import 'package:svant/features/splash/presentation/himalaya_backdrop.dart';
import 'package:svant/l10n/app_localizations.dart';

const double _w = 432; // logical
const double _h = 864; // logical  (2 : 1)
const double _pr = 2.5; // raster scale -> 1080 x 2160

/// Load every font in the app's FontManifest — the four brand faces plus
/// MaterialIcons / CupertinoIcons — so nothing renders as a tofu box.
Future<void> _loadFonts() async {
  final manifest = json.decode(await rootBundle.loadString('FontManifest.json'))
      as List<dynamic>;
  for (final family in manifest) {
    final loader = FontLoader(family['family'] as String);
    for (final font in family['fonts'] as List<dynamic>) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

Future<void> _shoot(GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: _pr);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  final f = File('store/screenshots/$name.png');
  f.parent.createSync(recursive: true);
  f.writeAsBytesSync(data!.buffer.asUint8List());
  expect(f.lengthSync(), greaterThan(0));
}

Widget _app(Widget home, SharedPreferences prefs) => ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('mr'),
        theme: AppTheme.light,
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: home,
      ),
    );

Future<GlobalKey> _mount(WidgetTester tester, Widget home) async {
  tester.view
    ..physicalSize = const Size(_w, _h)
    ..devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({'locale': 'mr'});
  final prefs = await SharedPreferences.getInstance();
  final key = GlobalKey();

  await tester.runAsync(() async {
    await _loadFonts();
    await tester.pumpWidget(RepaintBoundary(key: key, child: _app(home, prefs)));
    await Future<void>.delayed(const Duration(seconds: 3)); // asset futures
  });
  for (var i = 0; i < 14; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  return key;
}

void main() {
  testWidgets('01 library', (tester) async {
    final key = await _mount(tester, const HomeShell());
    await _shoot(key, '01-library');
  });

  testWidgets('02 aarti', (tester) async {
    final key = await _mount(tester, const AartiDetailScreen(id: 'a01'));
    await _shoot(key, '02-aarti');
  });

  testWidgets('03 about', (tester) async {
    final key = await _mount(tester, const AboutScreen());
    await _shoot(key, '03-about');
  });

  testWidgets('04 splash', (tester) async {
    tester.view
      ..physicalSize = const Size(_w, _h)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.runAsync(() async {
      await _loadFonts();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              backgroundColor: Color(0xFF0E1018),
              body: Stack(
                fit: StackFit.expand,
                children: [
                  HimalayaBackdrop(),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [Color(0x33000000), Color(0x00000000)],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment(0, -0.20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvantMark(size: 118, color: Color(0xFFEBB765)),
                        SizedBox(height: 24),
                        SvantWordmark(
                          fontSize: 44,
                          inkColor: Color(0xFFF4ECDC),
                          goldColor: Color(0xFFEBB765),
                        ),
                        SizedBox(height: 18),
                        Text(
                          'अंतरी जपलेला प्रकाश.',
                          style: TextStyle(
                            fontFamily: 'Tiro Devanagari Marathi',
                            color: Color(0xFFF4ECDC),
                            fontSize: 13.5,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(seconds: 2));
    });
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await _shoot(key, '04-splash');
  });
}
