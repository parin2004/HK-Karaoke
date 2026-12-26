# เปิดใช้งาน Hankha Karaoke จากภายนอกด้วย ngrok (ไม่ต้องมีโดเมนหรือ Public IP)

คู่มือนี้ใช้ ngrok Free ซึ่งให้ HTTPS development domain ที่ผูกกับบัญชีและใช้ซ้ำได้ โดยไม่ต้องเปิดพอร์ต Router หรือมี Public IP

> หมายเหตุสำคัญ: แอป WaterMusic ใช้ Server-Sent Events (SSE) สำหรับอัปเดตคิวแบบ Real-time จึงไม่ควรใช้ Cloudflare Quick Tunnel เพราะเอกสาร Cloudflare ระบุว่า Quick Tunnels ไม่รองรับ SSE ดู https://developers.cloudflare.com/tunnel/get-started/quick-tunnels/

## 1. สมัครและติดตั้ง ngrok

1. สมัครบัญชีฟรีที่ https://dashboard.ngrok.com/signup
2. ดาวน์โหลด ngrok สำหรับ Windows จาก https://ngrok.com/download
3. แตกไฟล์และวาง `ngrok.exe` ในโฟลเดอร์ที่จำง่าย เช่น `C:\\tools\\ngrok\\ngrok.exe`
4. เปิดหน้า Your Authtoken ใน Dashboard แล้วคัดลอก token (อย่าส่ง token ให้ผู้อื่น)

เปิด Command Prompt แล้วรัน (แทน YOUR_TOKEN ด้วย token ของคุณ):
```bat
C:\\tools\\ngrok\\ngrok.exe config add-authtoken YOUR_TOKEN
```

## 2. จดโดเมนฟรีของบัญชี

เปิดหน้า Domains ใน ngrok Dashboard แล้วจด Assigned Dev Domain เช่น `example-name.ngrok-free.app` (ใช้ชื่อโดเมนที่ Dashboard แสดงจริง)

## 3. เริ่ม Backend

เปิด Command Prompt หน้าต่างที่ 1:
```bat
cd /d C:\\xampp\\htdocs\\HK-Karaoke
set WATERMUSIC_PUBLIC_URL=https://example-name.ngrok-free.app
start-xampp.bat
```
เปลี่ยนโดเมนตัวอย่างเป็นโดเมนจริงของบัญชีคุณ หน้าต่างนี้ต้องเปิดค้างไว้

## 4. เปิด HTTPS Tunnel

เปิด Command Prompt หน้าต่างที่ 2:
```bat
C:\\tools\\ngrok\\ngrok.exe http 8080
```
ตรวจสอบว่า Forwarding URL ที่ ngrok แสดงตรงกับโดเมนที่ตั้งใน `WATERMUSIC_PUBLIC_URL`

## 5. ทดสอบ

- เปิด `https://example-name.ngrok-free.app/` จากมือถือที่ปิด Wi-Fi และใช้เครือข่ายมือถือ
- ถ้า ngrok แสดงหน้าเตือน ให้ผู้ใช้กด Visit เพื่อเข้าหน้าเว็บ (เป็น interstitial ของ Free plan)
- สร้างห้องจากหน้าแรก แล้วตรวจสอบ QR และลิงก์เชิญว่าชี้ไปยังโดเมน ngrok ไม่ใช่ localhost
- ทดสอบให้มือถืออีกเครื่องเพิ่มเพลงและตรวจว่าคิวบนจอหลักอัปเดตทันที

## ข้อจำกัดและความปลอดภัย

- Free plan ปัจจุบันมีโควตา 1 GB data transfer และ 20,000 HTTP requests ต่อเดือน; มี interstitial ก่อนเข้าเว็บ และมีข้อจำกัดการใช้งานอื่น ๆ ดู https://ngrok.com/docs/pricing-limits/free-plan-limits
- URL development domain ผูกกับบัญชีและไม่เปลี่ยนเมื่อรีสตาร์ต agent แต่ระบบจะเข้าถึงไม่ได้เมื่อปิดเครื่อง Backend หรือ ngrok
- ทุกคนที่รู้ URL สามารถเข้าถึงหน้าเว็บได้ อย่าเผยแพร่ URL ในที่สาธารณะก่อนสร้างห้อง ตั้งรหัส Host/Admin และ PIN แขก
- เก็บ Authtoken เป็นความลับ ไม่ใส่ไว้ใน GitHub หรือไฟล์ที่แชร์
- ทดสอบ SSE/การอัปเดตคิวจากเครือข่ายมือถือก่อนวันงานจริง และเตรียมแผนสำรองอินเทอร์เน็ต
