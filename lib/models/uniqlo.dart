import 'ingredient.dart'; // ดึงคลาส Ingredient มาใช้สำหรับระบุวัสดุเนื้อผ้า

class Uniqlo {
  String imgLabel;
  String imageUrl;
  String description;
  List<Ingredient> ingredients;
  double price; // เพิ่มราคาเพื่อใช้คำนวณเงินในหน้า Detail

  // Constructor ที่รองรับข้อมูลครบถ้วน
  Uniqlo(this.imageUrl, this.imgLabel, this.description, this.ingredients, this.price);

  static List<Uniqlo> samples = [
    Uniqlo(
      'assets/images/uni01.jpg',
      'เสื้อยืด Supima Cotton คอกลม',
      'เสื้อยืดที่ผลิตจากผ้าคอตตอน 100% เกรดพรีเมียม ให้สัมผัสนุ่มและเงางามเป็นพิเศษ ทนทานต่อการซัก ไม่ย้วยง่าย',
      [Ingredient(name: 'Supima Cotton', quantity: 100, unit: '%')],
      390.0,
    ),
    Uniqlo(
      'assets/images/uni02.jpg',
      'กางเกง Ultra Stretch Denim',
      'ยีนส์ที่ยืดหยุ่นได้ 360 องศา ให้ความคล่องตัวเหมือนกางเกงกีฬา แต่ยังคงลุคยีนส์ที่ทันสมัย',
      [
        Ingredient(name: 'Cotton', quantity: 90, unit: '%'),
        Ingredient(name: 'Polyester', quantity: 6, unit: '%'),
        Ingredient(name: 'Spandex', quantity: 4, unit: '%'),
      ],
      1290.0,
    ),
    Uniqlo(
      'assets/images/uni03.jpg',
      'เสื้อฮู้ด AIRism กัน UV',
      'ผ้าระบายอากาศได้ดีเยี่ยม พร้อมเทคโนโลยีป้องกันรังสี UV ช่วยปกป้องผิวจากแสงแดดขณะทำกิจกรรมกลางแจ้ง',
      [
        Ingredient(name: 'Polyester', quantity: 75, unit: '%'),
        Ingredient(name: 'Spandex', quantity: 25, unit: '%'),
      ],
      790.0,
    ),
    Uniqlo(
      'assets/images/uni04.jpg',
      'เสื้อเชิ้ต Oxford แขนยาว',
      'เสื้อเชิ้ตผ้า Oxford เนื้อหนาทนทาน ทรงมาตรฐานที่ใส่ได้ทั้งในวันทำงานและวันพักผ่อน',
      [Ingredient(name: 'Cotton', quantity: 100, unit: '%')],
      990.0,
    ),
    Uniqlo(
      'assets/images/uni05.jpg',
      'เสื้อหนาวขนเป็ด Ultra Light Down',
      'เสื้อขนเป็ดน้ำหนักเบาพิเศษที่พับเก็บใส่ถุงจิ๋วได้ ให้ความอบอุ่นสูงแม้ในอากาศหนาวจัด',
      [
        Ingredient(name: 'Down', quantity: 90, unit: '%'),
        Ingredient(name: 'Feather', quantity: 10, unit: '%'),
      ],
      2490.0,
    ),
    Uniqlo(
      'assets/images/uni06.jpg',
      'กางเกงขาสั้น Chino',
      'ผ้าคอตตอนชิโนเนื้อนุ่ม ฟอกสีให้ดูคลาสสิก ใส่สบายและแมตช์เข้าชุดได้ง่าย',
      [Ingredient(name: 'Cotton', quantity: 100, unit: '%')],
      790.0,
    ),
    Uniqlo(
      'assets/images/uni07.jpg',
      'เสื้อซับใน AIRism ไร้ขอบ',
      'เรียบเนียนไปกับผิว ระบายความชื้นได้รวดเร็ว ช่วยให้รู้สึกแห้งสบายตลอดทั้งวัน',
      [
        Ingredient(name: 'Polyester', quantity: 71, unit: '%'),
        Ingredient(name: 'Spandex', quantity: 29, unit: '%'),
      ],
      390.0,
    ),
    Uniqlo(
      'assets/images/uni08.jpg',
      'เสื้อคาร์ดิแกน Merino Wool',
      'ทำจากขนแกะเมริโน 100% เนื้อละเอียด มีความเงางามและสามารถซักเครื่องได้',
      [Ingredient(name: 'Merino Wool', quantity: 100, unit: '%')],
      990.0,
    ),
    Uniqlo(
      'assets/images/uni09.jpg',
      'กางเกง Smart Ankle Pants',
      'กางเกงขาห้าส่วน ทรงสวย ใส่แล้วดูเพรียว ยืดหยุ่นได้ดีทำให้ลุกนั่งสะดวกสบาย',
      [
        Ingredient(name: 'Polyester', quantity: 68, unit: '%'),
        Ingredient(name: 'Rayon', quantity: 28, unit: '%'),
        Ingredient(name: 'Spandex', quantity: 4, unit: '%'),
      ],
      1290.0,
    ),
    Uniqlo(
      'assets/images/uni10.jpg',
      'เสื้อเชิ้ต Flanel ลายสก็อต',
      'ผ้าสำลีนุ่มๆ ให้ความอบอุ่นกำลังดี เหมาะสำหรับใส่ตัวเดียวหรือใส่ทับเสื้อยืดเพื่อเพิ่มเลเยอร์',
      [Ingredient(name: 'Cotton', quantity: 100, unit: '%')],
      790.0,
    ),
  ];
}