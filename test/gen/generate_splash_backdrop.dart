// Rasterises the Himalayā splash backdrop to a PNG asset.
//
//   flutter test test/gen/generate_splash_backdrop.dart
//
// Re-run after editing `lib/features/splash/presentation/himalaya_backdrop.dart`.
// Output: assets/images/splash_himalaya.png (1284 x 2778, portrait).

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:svant/features/splash/presentation/himalaya_backdrop.dart';

void main() {
  testWidgets('generate assets/images/splash_himalaya.png', (tester) async {
    const size = Size(1284, 2778);
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: const SizedBox(
          width: 1284,
          height: 2778,
          child: HimalayaBackdrop(),
        ),
      ),
    );
    await tester.pump();

    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 1.0);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);

    final file = File('assets/images/splash_himalaya.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(data!.buffer.asUint8List());

    expect(file.existsSync(), isTrue);
    // ignore: avoid_print
    print('wrote ${file.path} (${file.lengthSync()} bytes)');
  });
}
