import 'package:flutter/material.dart';
import 'package:myapp/models/uniqlo.dart';

class UniqloDetail extends StatefulWidget {
  final Uniqlo uniqlo;

  const UniqloDetail({super.key, required this.uniqlo});

  @override
  State<UniqloDetail> createState() => _UniqloDetailState();
}

class _UniqloDetailState extends State<UniqloDetail> {
  // สร้างตัวแปรเก็บจำนวนสินค้า (เริ่มต้นที่ 1)
  double _currentValue = 1;

  @override
  Widget build(BuildContext context) {
    // คำนวณราคาสุทธิ (ราคา x จำนวนที่เลือก)
    double totalPrice = widget.uniqlo.price * _currentValue;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.uniqlo.imgLabel),
        backgroundColor: const Color(0xFFEE0000),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. รูปภาพสินค้า
            Image.asset(
              widget.uniqlo.imageUrl,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. ชื่อสินค้าและราคาสรุป
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.uniqlo.imgLabel,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        '฿${totalPrice.toInt()}', // ราคาจะเปลี่ยนตามแถบเลื่อน
                        style: const TextStyle(fontSize: 24, color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 3. รายละเอียดสินค้า
                  const Text("รายละเอียดสินค้า", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(widget.uniqlo.description, style: const TextStyle(fontSize: 16, color: Colors.black87)),
                  
                  const Divider(height: 40),

                  // 4. ส่วนของ "แถบเลื่อน (Slider)" เพื่อเลือกจำนวน
                  Text(
                    "จำนวนที่เลือก: ${_currentValue.toInt()} ชิ้น", 
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 10),
                  Slider(
                    value: _currentValue,
                    min: 1,
                    max: 20, // ตั้งค่าสูงสุดที่เลือกได้ (เช่น 20 ชิ้น)
                    divisions: 19, // จำนวนกึ่งกลางเพื่อให้เลื่อนแล้วลงล็อคเลขจำนวนเต็ม
                    label: _currentValue.toInt().toString(),
                    activeColor: const Color(0xFFEE0000),
                    inactiveColor: Colors.red[100],
                    onChanged: (double value) {
                      setState(() {
                        _currentValue = value; // อัปเดตสถานะเมื่อมีการเลื่อน
                      });
                    },
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("1 ชิ้น"),
                      Text("20 ชิ้น"),
                    ],
                  ),

                  const Divider(height: 40),

                  // 5. วัสดุที่ใช้ผลิต
                  const Text("วัสดุที่ใช้ผลิต", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...widget.uniqlo.ingredients.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text("• ${item.name}: ${item.quantity.toInt()}${item.unit}"),
                  )).toList(),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}