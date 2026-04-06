@echo off
title KindVet + NGROK Launcher
echo --------------------------------------------------
echo [KindVet] กำลังเปิดเซิร์ฟเวอร์ และ NGROK...
echo --------------------------------------------------
echo.
echo 1. เริ่มเซิร์ฟเวอร์ Django (Backend)
start "KindVet-Backend" cmd /c ".\.venv\Scripts\python.exe vet-clinic-project\backend\manage.py runserver 8000"
echo.
timeout /t 3
echo 2. เริ่ม NGROK (Forwarding 8000)
echo หากยังไม่ได้ตั้งค่า Authtoken กรุณารัน: ngrok config add-authtoken [YOUR_TOKEN] ก่อนครับ
ngrok http 8000
pause
