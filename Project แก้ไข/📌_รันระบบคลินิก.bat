@echo off
title KindVet System Launcher
echo --------------------------------------------------
echo [KindVet] กำลังเตรียมเปิดระบบคลินิกสัตวแพทย์ใจดี...
echo --------------------------------------------------
echo.
echo 1. กำลังเปิดบราวเซอร์ไปที่ http://127.0.0.1:8000
start "" "http://127.0.0.1:8000"
echo.
echo 2. กำลังเริ่มเซิร์ฟเวอร์ Django (กรุณาอย่าปิดหน้าต่างนี้)
echo --------------------------------------------------
.\.venv\Scripts\python.exe vet-clinic-project\backend\manage.py runserver 8000
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] ไม่สามารถรันเซิร์ฟเวอร์ได้! กรุณาตรวจสอบว่าติดตั้ง Python และ .venv ถูกต้องหรือไม่
    pause
)
