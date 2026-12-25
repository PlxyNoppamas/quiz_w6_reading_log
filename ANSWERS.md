# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: นางสาวนพมาศ ปานเพชร
รหัสนักศึกษา: 67113084
ค่าของฉัน (จาก lib/config.dart): minTitle = 4 · maxPages = 600

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด): lib/validators.dart:6-13
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"abc"` ข้อความ error ที่ขึ้น: ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร  → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `" abcd "`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด:trim() จะตัดช่องว่างหน้าหลังก่อนนับตัวอักษร จึงทำให้เหลือ 4 ตัว

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด):lib/screens/home_screen.dart:36
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: เพราะว่า เมื่อ กลับมาหน้า Home แล้วชื่อไม่ถูกขีดฆ่า ไอคอนไม่เปลี่ยน และตัวนับไม่เพิ่ม เพราะค่า finished เปลี่ยนแล้ว แต่ไม่ได้สั่งให้ Flutter เรียก build ใหม่ จอจึงยังแสดงค่าเดิม
- (ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด):lib/screens/home_screen.dart:19-27
  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (book == null) return; // Back was pressed, so nothing is added.
    setState(() => _books.add(book));
  }
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ:ได้ null และ lib/screens/home_screen.dart:25 สั่ง return จึงไม่เพิ่มหนังสือ
- ทำไมต้องตรวจ mounted หลัง await: ระหว่างรอ หน้า Home อาจถูกนำออกจาก widget tree แล้ว ถ้าเรียก setState ตอนนั้นจะเกิด error


## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่ง Book ของเล่มที่แตะ ผ่าน constructor ที่ lib/screens/home_screen.dart:32
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่ง Book ของเล่มที่แตะ ผ่าน constructor ที่ lib/screens/home_screen.dart:32
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:อยู่ใน _HomeScreenState ที่ lib/screens/home_screen.dart:17 เพราะ AddScreen ถูกทำลายเมื่อ pop ข้อมูลจะหาย และ Home เป็นหน้าที่แสดง list
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด):lib/screens/add_screen.dart:19-24

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Claude
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ:ตรวจโค้ดในไฟล์
