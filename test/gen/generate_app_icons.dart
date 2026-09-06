// Renders the source PNGs for the launcher icon. Run each test in its OWN
// `flutter test` process — two RepaintBoundary.toImage() calls in one process
// hang the second on this machine — then run flutter_launcher_icons:
//
//   flutter test test/gen/generate_app_icons.dart --plain-name "app_icon.png"
//   flutter test test/gen/generate_app_icons.dart --plain-name "app_icon_foreground.png"
//   dart run flutter_launcher_icons
//
// The PNG is written before teardown; a "Test timed out after 10 minutes"
// afterwards is a harmless teardown hang here — check the file, not the exit code.
//
// Outputs (1024x1024, both on the pre-dawn ground so they composite cleanly
// as an adaptive icon whose background colour is the same #141009):
//   assets/icons/app_icon.png             gold drop, larger  (legacy / iOS)
//   assets/icons/app_icon_foreground.png  gold drop, smaller (adaptive safe-zone)

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:svant/core/brand/svant_brand.dart';

const _ground = Color(0xFF141009); // pre-dawn; matches adaptive_icon_background
const _gold = Color(0xFFC89B54);

Future<void> _write(WidgetTester tester, double markSize, String path) async {
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: SizedBox(
        width: 1024,
        height: 1024,
        child: ColoredBox(
          color: _ground,
          child: Center(child: SvantMark(size: markSize, color: _gold)),
        ),
      ),
    ),
  );
  await tester.pump();
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 1.0);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(data!.buffer.asUint8List());
  expect(file.lengthSync(), greaterThan(0));
}

void main() {
  testWidgets('app_icon.png', (tester) async {
    tester.view
      ..physicalSize = const Size(1024, 1024)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await _write(tester, 560, 'assets/icons/app_icon.png');
  });

  testWidgets('app_icon_foreground.png', (tester) async {
    tester.view
      ..physicalSize = const Size(1024, 1024)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await _write(tester, 404, 'assets/icons/app_icon_foreground.png');
  });
}
