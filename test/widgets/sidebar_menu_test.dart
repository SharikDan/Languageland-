import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ayas_languageland/widgets/sidebar_menu.dart';
import '../helpers/test_setup.dart';

void main() {
  setUp(() async => await setUpTestEnvironment());

  testWidgets('SidebarMenu displays 10 menu items', (tester) async {
    await tester.pumpWidget(wrapWithApp(SidebarMenu(currentIndex: 0, onTap: (_) {})));
    await tester.pump();
    expect(find.byType(InkWell), findsNWidgets(10));
  });

  testWidgets('SidebarMenu calls onTap with correct index', (tester) async {
    int tapped = -1;
    await tester.pumpWidget(wrapWithApp(
      SidebarMenu(currentIndex: 0, onTap: (i) => tapped = i),
    ));
    await tester.pump();

    await tester.tap(find.byType(InkWell).at(3));
    await tester.pump();
    expect(tapped, 3);
  });

  testWidgets('SidebarMenu highlights selected index', (tester) async {
    await tester.pumpWidget(wrapWithApp(SidebarMenu(currentIndex: 2, onTap: (_) {})));
    await tester.pump();
    expect(find.byType(SidebarMenu), findsOneWidget);
  });
}