import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:dukkani/core/theme/app_theme_controller.dart';
import 'package:dukkani/main.dart';

void main() {
  testWidgets(
      'DukkaniApp navigates all flows including Exchange, Debt Details, Reports, Inventory, and Onboarding',
      (WidgetTester tester) async {
    appThemeController.value = ThemeMode.light;

    await tester.pumpWidget(const DukkaniApp());
    await tester.pumpAndSettle();

    // 1. Invoices -> Returns -> Exchange Flow
    await tester.tap(find.byTooltip('الفواتير'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('المرتجعات'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('استبدال').first);
    await tester.pumpAndSettle();
    expect(find.text('استبدال منتج'), findsOneWidget);
    await tester.tap(find.text('#1042 · بيع مباشر'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('اختيار المنتج البديل'));
    await tester.pumpAndSettle();
    expect(find.text('اختيار المنتج البديل'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 2. Debts -> Archived Debtors -> Back -> Debtor Details -> Movement Details
    await tester.tap(find.byTooltip('الديون'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('النشطون'));
    await tester.pumpAndSettle();
    expect(find.text('المديونون المؤرشفون'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('أبو سامر الحلبي'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('فاتورة بيع #1050'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('فاتورة بيع #1050'));
    await tester.pumpAndSettle();
    expect(find.text('تفاصيل حركة الدين'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, 500));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 3. More -> Reports -> Profit & Loss Detail -> Export Sheet
    await tester.tap(find.byTooltip('المزيد'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('التقارير والإحصائيات'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('التقارير والإحصائيات'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('الأرباح والخسائر'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('الأرباح والخسائر'));
    await tester.pumpAndSettle();
    expect(find.text('صافي الربح التقديري'), findsOneWidget);
    await tester.ensureVisible(find.text('تصدير التقرير'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('تصدير التقرير'));
    await tester.pumpAndSettle();
    expect(find.text('إنشاء الملف'), findsOneWidget);
    await tester.tap(find.text('إنشاء الملف'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, 500));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, 500));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    // 4. Products & Categories -> Custom SVG Category Illustrations
    await tester.tap(find.byTooltip('المنتجات'));
    await tester.pumpAndSettle();
    expect(find.text('الأغذية'), findsOneWidget);
    expect(find.text('المجمدات'), findsOneWidget);
    await tester.tap(find.text('إدارة التصنيفات'));
    await tester.pumpAndSettle();
    expect(find.text('التصنيفات الجاهزة'), findsOneWidget);
    await tester.tap(find.text('تصنيف جديد'));
    await tester.pumpAndSettle();
    expect(find.text('معاينة التصنيف'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'بهارات وتوابل');
    await tester.pump();
    await tester.tap(find.text('حفظ التصنيف'));
    await tester.pumpAndSettle();
    expect(find.text('بهارات وتوابل'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 5. Add New Product flow & interactive pickers
    await tester.tap(find.text('إضافة منتج'));
    await tester.pumpAndSettle();
    expect(find.text('إضافة منتج'), findsOneWidget);

    await tester.tap(find.text('صورة المنتج'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('التقاط صورة'));
    await tester.pumpAndSettle();
    expect(find.text('تمت إضافة الصورة'), findsOneWidget);
    expect(find.text('تغيير الصورة'), findsOneWidget);

    await tester.ensureVisible(find.text('مسح أو توليد باركود داخلي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('مسح أو توليد باركود داخلي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('توليد باركود داخلي'));
    await tester.pumpAndSettle();
    expect(find.text('200000104288'), findsOneWidget);

    await tester.ensureVisible(find.text('اختر التصنيف'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('اختر التصنيف'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('المشروبات'));
    await tester.pumpAndSettle();
    expect(find.text('المشروبات'), findsOneWidget);

    await tester.tap(find.text('حفظ المنتج'));
    await tester.pumpAndSettle();
    expect(find.text('التصنيفات'), findsOneWidget);

    // 5b. Category Products screen (Food) -> SVG icons & cards
    await tester.ensureVisible(find.text('الأغذية'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('الأغذية'));
    await tester.pumpAndSettle();
    expect(find.text('126 منتج'), findsOneWidget);
    expect(find.text('آخر إضافة'), findsOneWidget);
    expect(find.text('أرز 1 كغ'), findsOneWidget);
    await tester.tap(find.byTooltip('رجوع'));
    await tester.pumpAndSettle();

    // 6. Barcode Scanner screen -> SVG assets & compact tray
    await tester.tap(find.byTooltip('الرئيسية'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('مسح الباركود'));
    await tester.pumpAndSettle();
    expect(find.text('وجّه الكاميرا نحو الباركود'), findsOneWidget);
    expect(find.text('تمت إضافة المنتج'), findsOneWidget);
    expect(find.text('تراجع عن آخر مسح'), findsOneWidget);
    expect(find.text('عرض الكل'), findsOneWidget);
    expect(find.text('متابعة البيع'), findsOneWidget);
  });
}
