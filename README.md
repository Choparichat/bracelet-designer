# ออกแบบสร้อยลูกปัด

เว็บให้ลูกค้าออกแบบสร้อยข้อมือ ชาร์มห้อย และสร้อยเชือกเอง พร้อมหน้าจัดการลูกปัดของร้าน
เว็บ: https://choparichat.github.io/bracelet-designer/

## ไฟล์
- `index.html` หน้าเว็บทั้งหมด
- `catalog.json` ข้อมูลลูกปัด ราคา สต็อก และแบบสำเร็จของร้าน (หน้าเจ้าของร้านแก้ไฟล์นี้ให้อัตโนมัติ)
- `beads/`, `designs/` รูปที่เจ้าของร้านอัปโหลด
- `config.js` บอกว่าบันทึกข้อมูลลง repo ไหน

## เจ้าของร้านเข้าระบบ
1. สร้าง token ที่ https://github.com/settings/personal-access-tokens/new
   - Repository access: Only select repositories → `bracelet-designer`
   - Permissions → Repository permissions → Contents: **Read and write**
2. เปิด `https://choparichat.github.io/bracelet-designer/#owner` วาง token แล้วกดเข้าสู่ระบบ
3. ทุกการแก้ไขจะบันทึกลง repo อัตโนมัติ ลูกค้าเห็นภายใน 1–2 นาที

token เก็บไว้ในเบราว์เซอร์เครื่องนั้นเท่านั้น ห้ามส่งให้ใคร ถ้าหายหรือหมดอายุ สร้างใหม่ได้
