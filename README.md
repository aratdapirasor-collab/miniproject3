# Mini Project • Activity List Screen (Flutter)

แอปพลิเคชันหน้าจอ **รายการกิจกรรม (Activity List Screen)** พัฒนาด้วย **Flutter (Material 3)** เพื่อประยุกต์ความรู้จากบทที่ 3 เรื่อง **UI/UX Design, Flutter Widgets และ Layout**

## ภาพตัวอย่างผลการรันหน้าจอ

![Activity List Screen](screenshots/activity_list_screen.png)

## ฟีเจอร์หลัก

- **สรุปภาพรวมกิจกรรม (Summary Stats)**: แสดงจำนวนกิจกรรมทั้งหมด เปิดรับสมัคร และที่ลงทะเบียนแล้ว รวมถึงปุ่มแสดงชั่วโมงกิจกรรมสะสม
- **ค้นหาแบบเรียลไทม์ (Search Bar)**: ค้นหาจากชื่อกิจกรรม สถานที่ ผู้จัด หรือหมวดหมู่ พร้อมปุ่มล้างคำค้นหา
- **ตัวกรองหมวดหมู่ (Filter Pills)**: กรองรายการกิจกรรมได้ทั้ง `ทั้งหมด`, `ลงทะเบียนแล้ว`, `วิชาการ`, `เวิร์กชอป`, `จิตอาสา`, `กีฬา` และ `ศิลปวัฒนธรรม`
- **การ์ดรายการกิจกรรม (Activity Card)**: แสดงข้อมูลสำคัญอย่างเป็นลำดับ ได้แก่ หมวดหมู่ สถานะ (Badge) ไอคอนประจำกิจกรรม ชื่อกิจกรรม วันที่/เวลา สถานที่ แถบความคืบหน้าจำนวนผู้เข้าร่วม และจำนวนชั่วโมงกิจกรรม
- **หน้ารายละเอียดแบบ Bottom Sheet**: แตะที่การ์ดกิจกรรมเพื่อดูรายละเอียดครบถ้วน พร้อมปุ่ม **ลงทะเบียน / ยกเลิกการลงทะเบียน** ที่อัปเดตสถานะ จำนวนผู้เข้าร่วม และชั่วโมงสะสมทันที
- **Responsive Layout**: รองรับหน้าจอมือถือแบบ 1 คอลัมน์ (`SliverList`) และหน้าจอแท็บเล็ต/เดสก์ท็อปแบบ 2 คอลัมน์ (`SliverGrid`) ด้วย `LayoutBuilder`
- **Empty State**: แสดงข้อความและปุ่มล้างตัวกรองเมื่อไม่พบกิจกรรมที่ตรงกับเงื่อนไข

## แนวคิด UI/UX และ Flutter Widgets ที่ใช้

| ด้าน | รายละเอียด |
|---|---|
| Visual Design | โทนสีสว่าง สะอาดตา (พื้นหลัง `#F4F6FA`, การ์ดสีขาวขอบบาง, สีสถานะแยกชัดเจนตามความหมาย) |
| Typography & Hierarchy | แยกขนาดและน้ำหนักตัวอักษรชัดเจนระหว่างหัวข้อ ชื่อกิจกรรม ข้อมูลรอง และป้ายสถานะ |
| Layout & Scrolling | `SafeArea`, `LayoutBuilder`, `ConstrainedBox`, `CustomScrollView`, `SliverList`, `SliverGrid`, `Row`, `Column`, `Expanded` |
| Reusable Widgets | `SummaryStatsRow`, `ActivityCard`, `ActivityDetailSheet` |
| Interactivity | `TextField`, `InkWell`, `showModalBottomSheet`, `FilledButton`, `SnackBar`, `LinearProgressIndicator` |

## โครงสร้างโปรเจกต์

```text
lib/
├── main.dart                         # จุดเริ่มต้นแอปและการตั้งค่า Material 3 Theme
├── models/
│   └── activity.dart                 # Data Model (Activity, ActivityCategory, ActivityStatus)
├── data/
│   └── mock_activities.dart          # ข้อมูลตัวอย่างกิจกรรม 7 รายการ
├── screens/
│   └── activity_list_screen.dart     # หน้าจอหลัก Activity List Screen (Search, Filter, Responsive)
└── widgets/
    ├── summary_stats_row.dart        # การ์ดสรุปจำนวนกิจกรรม
    ├── activity_card.dart            # การ์ดแสดงรายการกิจกรรม
    └── activity_detail_sheet.dart    # Modal Bottom Sheet แสดงรายละเอียดและลงทะเบียน
test/
└── widget_test.dart                  # Widget Tests สำหรับตรวจสอบการทำงานหลัก
```

## วิธีรันโปรเจกต์

```bash
flutter pub get
flutter run
```

## วิธีตรวจสอบโค้ดและรันทดสอบ

```bash
flutter analyze
flutter test
```

## Checklist ก่อนส่ง

- [x] แอปสามารถรันได้โดยไม่มี Error (`flutter analyze` ผ่าน, `flutter test` ผ่าน 4/4)
- [x] Activity List แสดงผลครบถ้วนทั้งข้อมูลสำคัญและสถานะ
- [x] UI อ่านง่าย จัด Layout และ Responsive เหมาะสม
- [x] บันทึก Screenshot ผลการรันจาก Simulator ไว้ที่ `screenshots/activity_list_screen.png`
- [ ] Push Source Code ขึ้น GitHub Repository และแนบ URL + Screenshot ใน Assignment
