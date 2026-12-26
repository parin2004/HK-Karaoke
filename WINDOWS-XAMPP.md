# ติดตั้ง Hankha Hospital New Year Karaoke 2027 บน Windows + XAMPP

> แอปนี้ใช้ Python เป็น Backend ไม่ใช่ PHP และไม่ใช้ MySQL เป็นฐานข้อมูล XAMPP ใช้ Apache เป็น Reverse Proxy ได้ ส่วน MySQL ของ XAMPP ไม่จำเป็นต้องเปิดสำหรับแอปนี้

## 1. เตรียมเครื่อง

- Windows 10/11 หรือ Windows Server
- XAMPP Control Panel และ Apache
- Python 3.10 ขึ้นไป (แนะนำ Python 3.12) จาก https://www.python.org/downloads/windows/
- เปิดตัวเลือก "Add Python to PATH" ระหว่างติดตั้ง

## 2. ดาวน์โหลดโปรเจกต์

ดาวน์โหลด ZIP ของ branch `hankha-new-year-2027` จาก GitHub:
https://github.com/parin2004/HK-Karaoke/archive/refs/heads/hankha-new-year-2027.zip

แตกไฟล์ไว้ในโฟลเดอร์ เช่น `C:\\xampp\\htdocs\\HK-Karaoke` หรือ `C:\\HK-Karaoke`

## 3. เริ่ม Backend

ดับเบิลคลิก `start-xampp.bat` ในโฟลเดอร์โปรเจกต์ สคริปต์จะสร้าง Python virtual environment และติดตั้ง dependencies ให้โดยอัตโนมัติ จากนั้นเริ่ม Backend ที่ `127.0.0.1:8080`

หน้าต่าง Command Prompt ต้องเปิดค้างไว้ขณะใช้งาน

## 4. ใช้ Apache ของ XAMPP เป็น Reverse Proxy

ไม่ควรคัดลอกไฟล์ Python ไปไว้ใน htdocs เพื่อหวังให้ Apache ประมวลผล Python โดยตรง ให้ Apache ส่งต่อคำขอไปยัง Backend ที่พอร์ต 8080

- เปิด `C:\\xampp\\apache\\conf\\httpd.conf`
- ตรวจสอบ/เปิดโมดูล `mod_proxy` และ `mod_proxy_http` ตามตัวอย่างใน `xampp-apache-vhost.example.conf`
- นำ VirtualHost ตัวอย่างไปใส่ใน `httpd-vhosts.conf` และแก้ ServerName เป็นโดเมนจริง
- ตรวจสอบ Syntax ด้วย `httpd.exe -t` จากโฟลเดอร์ `C:\\xampp\\apache\\bin`
- Restart Apache ผ่าน XAMPP Control Panel

## 5. HTTPS และ Public URL

สำหรับการใช้งานจากมือถือภายนอกสถานที่ ต้องมีโดเมนจริงที่ DNS ชี้มายัง Public IP ของเครื่อง และ HTTPS certificate ที่เชื่อถือได้

ก่อนเริ่ม Backend ให้กำหนด Environment Variable:
```bat
set WATERMUSIC_PUBLIC_URL=https://karaoke.yourdomain.com
start-xampp.bat
```

ถ้าใช้ Apache เป็นทางเข้าหลัก ให้ตั้งค่า HTTPS VirtualHost และใบรับรอง TLS ใน Apache ก่อนเปิดให้แขกใช้งานจริง อย่าใช้ self-signed certificate สำหรับแขกทั่วไป เพราะมือถือจะแสดงคำเตือนและอาจปฏิเสธการเชื่อมต่อ

## 6. พอร์ตและ MySQL

- Backend ใช้พอร์ต 8080 ภายในเครื่อง
- Apache ใช้พอร์ต 80/443 ตามการตั้งค่า
- แอปนี้ไม่ใช้ MySQL ดังนั้นข้อความ XAMPP ว่า port 3306 ถูกใช้งานโดย MySQL ตัวอื่น ไม่ได้ขัดขวาง Karaoke และไม่จำเป็นต้องหยุดหรือย้าย MySQL ตัวนั้น
- ถ้า Apache เริ่มไม่ได้ ให้ตรวจสอบว่าพอร์ต 80/443 ถูกโปรแกรมอื่นใช้อยู่หรือไม่

## 7. ข้อมูลและการสำรอง

ข้อมูลห้องและกุญแจเข้ารหัสเก็บใน:
`%LOCALAPPDATA%\\HankhaKaraoke\\`

สำรองโฟลเดอร์นี้เป็นประจำ และเก็บทั้ง `rooms.json` กับโฟลเดอร์ `state` ไว้ด้วยกัน ห้ามลบโฟลเดอร์ state เพราะมีกุญแจที่ใช้ถอดรหัสข้อมูลห้อง

## ข้อจำกัด

คู่มือนี้เตรียมวิธีรัน Backend บน Windows และใช้ Apache เป็น Reverse Proxy แต่ยังต้องตั้งค่าโดเมน, DNS, HTTPS และ firewall ตามเครือข่ายจริงก่อนจะมี Public URL ใช้งานได้
