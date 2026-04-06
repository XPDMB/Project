import os
import django
import sys

# Set up Django environment
sys.path.append(os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'vetclinic.settings')
django.setup()

from django.contrib.auth.models import User
from clinic_api.models import Profile

staff_list = [
    {"username": "arm@kindvet.com", "name": "จารย์ อาร์ม"},
    {"username": "tle@kindvet.com", "name": "หมอเติ้ล"},
    {"username": "tee@kindvet.com", "name": "หมอตี้"},
]

print("กำลังเพิ่มรายชื่อพนักงานลงระบบ...")
for s in staff_list:
    email = s["username"]
    if not User.objects.filter(username=email).exists():
        u = User.objects.create_user(username=email, email=email, password="password")
        Profile.objects.create(user=u, display_name=s["name"], role=Profile.ROLE_VET)
        print(f"✅ เพิ่มสำเร็จ: {s['name']} (อีเมลล็อกอิน: {email} | รหัสผ่าน: password)")
    else:
        u = User.objects.get(username=email)
        prof, created = Profile.objects.get_or_create(user=u)
        prof.display_name = s["name"]
        prof.role = Profile.ROLE_VET
        prof.save()
        print(f"🔄 อัปเดตข้อมูล: {s['name']} (อีเมลล็อกอิน: {email})")

print("🎉 เสร็จสมบูรณ์! คุณสามารถเลือกลงตารางเวรบนหน้าเว็บได้เลยครับ")
