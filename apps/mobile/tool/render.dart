// Shared by the export tools: fonts, the art theme and saving a widget as PNG.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/brand/brand_colors.dart';
import 'package:kippu/theme/app_theme.dart';

/// The paper theme on the warm paper of the brand, so the notches of the
/// tickets open onto the background of the art.
const artTheme = KTheme(
  name: 'art',
  paper: Brand.cream,
  card: Brand.cream,
  ink: Brand.ink,
  inkSoft: Color(0xFF4A4843),
  inkFaint: Color(0xFF9B978E),
  line: Color(0xFFD8D4CA),
  borderColor: Brand.ink,
  shadow: Brand.ink,
  accent: Brand.ink,
  n5: Color(0xFFF0F0F0),
  n4: Color(0xFFDCDCDC),
  n3: Color(0xFFC6C6C6),
  n2: Color(0xFFAEAEAE),
  n1: Color(0xFF959595),
  again: Brand.ink,
  hard: Brand.ink,
  good: Brand.ink,
  easy: Brand.ink,
  border: 3,
  shadowOff: 6,
  radiusScale: 0,
);

Future<void> loadFonts() async {
  // The app's theme reads its settings. In memory: a file write would never
  // finish inside a widget test.
  await Hive.openBox('srs_meta', bytes: Uint8List(0));

  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File('assets/fonts/$f').readAsBytesSync();
      loader.addFont(
        Future.value(ByteData.sublistView(Uint8List.fromList(bytes))),
      );
    }
    await loader.load();
  }

  await load('ShipporiMincho', [
    'ShipporiMincho-Regular.ttf',
    'ShipporiMincho-Medium.ttf',
    'ShipporiMincho-Bold.ttf',
  ]);
  await load('KanaDigital', ['MPlus1Code-Kana.ttf']);
  await load('PlexMono', [
    'IBMPlexMono-Regular.ttf',
    'IBMPlexMono-Medium.ttf',
    'IBMPlexMono-Bold.ttf',
  ]);
}

/// Lays [child] out at half of [width] × [height] and saves it at full size.
Future<void> savePng(
  WidgetTester tester,
  String path,
  int width,
  int height,
  Widget child, {
  Color background = Brand.cream,
}) async {
  final view = Size(width / 2, height / 2);
  tester.view.physicalSize = view * 2;
  tester.view.devicePixelRatio = 2;
  final key = GlobalKey();
  // A fresh tree for each image, so nothing of the last one stays.
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(kt),
      locale: const Locale('pt'),
      supportedLocales: const [Locale('pt')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: key,
          child: Material(
            color: background,
            child: SizedBox.fromSize(size: view, child: child),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path)
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// What android/app/src/main/res/layout/kanji_widget.xml draws.
class WidgetPicture extends StatelessWidget {
  const WidgetPicture({super.key, this.dark = false});
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final ink = dark ? Brand.cream : Brand.ink;
    final paper = dark ? Brand.ink : Brand.cream;
    TextStyle serif(double size, [FontWeight w = FontWeight.w700]) => TextStyle(
      fontFamily: 'ShipporiMincho',
      fontFamilyFallback: const ['KanaDigital'],
      fontSize: size,
      fontWeight: w,
      height: 1.15,
      color: ink,
    );
    return Container(
      width: 300,
      height: 130,
      decoration: BoxDecoration(
        color: paper,
        border: Border.all(color: ink, width: 3),
        boxShadow: [
          BoxShadow(
            color: dark ? const Color(0xFF55524B) : Brand.ink,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 112,
            child: Center(child: Text('日', style: serif(66))),
          ),
          Container(width: 3, color: ink),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: ink,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    child: Text(
                      'KANJI DO DIA',
                      style: TextStyle(
                        fontFamily: 'PlexMono',
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: paper,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('dia, sol', style: serif(19)),
                  Text('にち', style: serif(15, FontWeight.w400)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
