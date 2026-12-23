import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tohfah/providers/store_provider.dart';
import 'package:tohfah/main.dart';

Future<void> pumpTohfahApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});

  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => StoreProvider(prefs),
      child: TohfahApp(prefs: prefs),
    ),
  );

  await tester.pumpAndSettle();
}

void main() {
  testWidgets('opening a product shows its details and price', (
    WidgetTester tester,
  ) async {
    await pumpTohfahApp(tester);

    expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    expect(find.text('حذاء رياضي كلاسيكي'), findsOneWidget);
    await tester.ensureVisible(find.text('حذاء رياضي كلاسيكي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('حذاء رياضي كلاسيكي'));
    await tester.pumpAndSettle();

    expect(find.text('تفاصيل المنتج'), findsOneWidget);
    expect(find.text('حذاء رياضي كلاسيكي'), findsOneWidget);
    expect(find.text('289 ر.ق'), findsOneWidget);
    expect(find.text('وصف المنتج'), findsOneWidget);
  });

  testWidgets('search filters the product catalog', (
    WidgetTester tester,
  ) async {
    await pumpTohfahApp(tester);

    await tester.enterText(find.byType(TextField), 'ساعة');
    await tester.pump();

    expect(find.text('ساعة يد أنيقة'), findsOneWidget);
    expect(find.text('حذاء رياضي كلاسيكي'), findsNothing);
  });

  testWidgets('products are grouped into horizontal rows by category', (
    WidgetTester tester,
  ) async {
    await pumpTohfahApp(tester);

    final fashionRow = find.byKey(const ValueKey('category-row-أزياء'));
    expect(fashionRow, findsOneWidget);
    expect(
      tester.widget<ListView>(fashionRow).scrollDirection,
      Axis.horizontal,
    );
    expect(
      find.descendant(of: fashionRow, matching: find.text('سماعات لاسلكية')),
      findsNothing,
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();
    final electronicsRow = find.byKey(
      const ValueKey('category-row-إلكترونيات'),
    );
    expect(electronicsRow, findsOneWidget);
    expect(
      tester.widget<ListView>(electronicsRow).scrollDirection,
      Axis.horizontal,
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();
    final accessoriesRow = find.byKey(const ValueKey('category-row-إكسسوارات'));
    expect(accessoriesRow, findsOneWidget);
    expect(
      tester.widget<ListView>(accessoriesRow).scrollDirection,
      Axis.horizontal,
    );
  });

  testWidgets('theme toggle switches between light and dark modes', (
    WidgetTester tester,
  ) async {
    await pumpTohfahApp(tester);

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
    await tester.tap(find.byTooltip('الوضع الداكن'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(find.byTooltip('الوضع الفاتح'), findsOneWidget);

    await tester.ensureVisible(find.text('حذاء رياضي كلاسيكي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('حذاء رياضي كلاسيكي'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('الوضع الفاتح'), findsOneWidget);

    await tester.tap(find.byTooltip('الوضع الفاتح'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
    expect(find.byTooltip('الوضع الداكن'), findsOneWidget);
  });
}
