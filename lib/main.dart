import 'package:flutter/material.dart';
import 'package:myapp/models/uniqlo.dart'; // ตรวจสอบ path ให้ถูกต้องตามโปรเจกต์คุณ
import 'uniqlo_detail.dart'; // หากแยกไฟล์หน้ารายละเอียดไว้

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        // ปรับให้ AppBar ดูเรียบง่ายแต่ทันสมัย
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0.5,
        ),
      ),
      home: const MyHomePage(title: 'UNIQLO'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // สีพื้นหลังเทาอ่อนเพื่อให้ Card เด่นขึ้น
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          itemCount: Uniqlo.samples.length,
          itemBuilder: (BuildContext context, int index) {
            return buildUniqloCard(Uniqlo.samples[index], context);
          },
        ),
      ),
    );
  }

  // ปรับแต่ง Card ให้เหมือนตัวอย่างรูปภาพอาหารที่ส่งมา
  Widget buildUniqloCard(Uniqlo uniqlo, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UniqloDetail(uniqlo: uniqlo)),
        );
      },
      child: Card(
        elevation: 3, // เพิ่มเงาเล็กน้อย
        margin: const EdgeInsets.only(bottom: 20), // ระยะห่างระหว่างรายการ
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), // ขอบมน
        clipBehavior: Clip.antiAlias, // ตัดขอบรูปภาพให้มนตาม Card
        child: Column(
          children: <Widget>[
            // ส่วนรูปภาพขนาดใหญ่
            Image.asset(
              uniqlo.imageUrl,
              height: 200, // กำหนดความสูงให้คงที่เพื่อให้ดูเป็นระเบียบ
              width: double.infinity,
              fit: BoxFit.cover, // ให้รูปขยายเต็มพื้นที่
            ),
            // แถบชื่อสินค้าด้านล่าง (คล้ายในรูปส้มตำไทย)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: Colors.white,
              child: Text(
                uniqlo.imgLabel,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}