/*
 * Copyright (c) 2019-2026 北京简单一点科技有限公司, All rights reserved.
 */
import 'package:aix_player/core/ui/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> showLogo(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  final context = tester.element(find.byType(SizedBox));
  await tester.runAsync(
    () =>
        precacheImage(const AssetImage('assets/images/app_logo.png'), context),
  );
  await tester.pumpWidget(const AnimatedSplashScreen());
}

void main() {
  testWidgets('fast startup keeps the full resolution logo still', (
    tester,
  ) async {
    await showLogo(tester);
    final logo = tester.widget<Image>(find.byType(Image));
    expect(logo.image, isA<AssetImage>());
    expect(logo.width, 240);
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.binding.transientCallbackCount, 0);
    await tester.pumpWidget(const AnimatedSplashScreen(exiting: true));
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.binding.transientCallbackCount, 0);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('slow startup plays a single sweep after 350ms', (tester) async {
    await showLogo(tester);
    await tester.pump(const Duration(milliseconds: 349));
    expect(tester.binding.transientCallbackCount, 0);
    await tester.pump(const Duration(milliseconds: 1));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pump(const Duration(milliseconds: 596));
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('readiness interrupts an active sweep', (tester) async {
    await showLogo(tester);
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(const AnimatedSplashScreen(exiting: true));
    expect(tester.binding.transientCallbackCount, 0);
  });
}
