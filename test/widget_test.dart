import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// ต้อง import ไฟล์ที่เกี่ยวข้องกับ UniqloApp ด้วย หากมันอยู่ในไฟล์แยก
// ตัวอย่าง: import 'package:myapp/main.dart'; 
// (สมมติว่า UniqloApp อยู่ใน main.dart)
import 'package:myapp/main.dart'; // แก้ myapp เป็นชื่อโปรเจกต์ของคุณ

void main() {
  // ลบ 'Counter increments smoke test' ออก
  
  testWidgets('Uniqlo app displays title and product list', (WidgetTester tester) async {
    // ใช้ UniqloApp (ตัวใหญ่) ตามการแก้ไขใน main.dart
    await tester.pumpWidget(const UniqloApp()); 

    // ตรวจสอบว่า Title ของ AppBar แสดงผล
    expect(find.text('Uniqlo Shop'), findsOneWidget); 
    
    // ตรวจสอบว่า Widget ListView ถูกแสดงผล
    expect(find.byType(ListView), findsOneWidget); 
    
    // ตรวจสอบว่าสินค้าแรกแสดงป้ายกำกับ 'uni01'
    expect(find.text('uni01'), findsOneWidget); 
  });
}