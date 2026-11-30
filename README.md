# ออกแบบสร้อยลูกปัด

เว็บให้ลูกค้าออกแบบสร้อยข้อมือ ชาร์มห้อย และสร้อยเชือกเอง พร้อมหน้าจัดการลูกปัดของร้าน

## ไฟล์
- `index.html` หน้าเว็บทั้งหมด
- `catalog.json` ข้อมูลลูกปัดชุดเริ่มต้น (ใช้เมื่อฐานข้อมูลยังว่าง)
- `config.js` ค่าการเชื่อมต่อ Supabase
- `supabase/setup.sql` คำสั่งสร้างตารางและสิทธิ์ ใช้ครั้งเดียว

## ตั้งค่าครั้งแรก
1. สมัคร https://supabase.com แล้วสร้างโปรเจกต์ใหม่ (ฟรี)
2. เปิด SQL Editor วางเนื้อหา `supabase/setup.sql` ใส่อีเมลเจ้าของร้านแทน `OWNER_EMAIL` แล้วกด Run
3. Project Settings → API คัดลอก Project URL และ anon public key ใส่ใน `config.js`
4. Authentication → URL Configuration ใส่ลิงก์เว็บของร้านใน Site URL และ Redirect URLs
5. เปิด GitHub Pages: Settings → Pages → Branch `main` / root

## เจ้าของร้านเข้าระบบ
เปิด `ลิงก์เว็บ#owner` ใส่อีเมล กดส่งลิงก์ แล้วกดลิงก์ในอีเมลบนเครื่องเดียวกัน
ทุกการแก้ไขจะบันทึกขึ้นฐานข้อมูลอัตโนมัติ ลูกค้าเห็นทันทีเมื่อเปิดหน้าใหม่
