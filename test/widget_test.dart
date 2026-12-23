import 'package:activity_list_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Activity list screen renders key sections and cards',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ActivityListApp());

    expect(find.text('รายการกิจกรรม'), findsOneWidget);
    expect(find.text('7 กิจกรรม'), findsOneWidget);
    expect(
      find.text('Flutter UI/UX Bootcamp: สร้างแอปให้สวยและใช้งานจริง'),
      findsOneWidget,
    );
  });

  testWidgets('Filtering by search query narrows activity list',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ActivityListApp());

    await tester.enterText(find.byType(TextField), 'Mini Run');
    await tester.pump();

    expect(find.text('1 กิจกรรม'), findsOneWidget);
    expect(
      find.text('Campus Mini Run 5K วิ่งเพื่อสุขภาพต้อนรับปีใหม่'),
      findsOneWidget,
    );
  });

  testWidgets('Filtering by registered chip shows only registered activities',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ActivityListApp());

    await tester.tap(find.text('ลงทะเบียนแล้ว').first);
    await tester.pump();

    expect(find.text('2 กิจกรรม'), findsOneWidget);
  });

  testWidgets('Opening detail sheet allows registering an open activity',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ActivityListApp());

    await tester.tap(
      find.text('เสวนาวิชาการ AI กับอนาคตสายอาชีพเทคโนโลยี'),
    );
    await tester.pumpAndSettle();

    expect(find.text('ลงทะเบียนเข้าร่วมกิจกรรม'), findsOneWidget);
    await tester.tap(find.text('ลงทะเบียนเข้าร่วมกิจกรรม'));
    await tester.pumpAndSettle();

    expect(find.text('8 ชม.'), findsOneWidget);
  });
}
