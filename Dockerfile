# 1. ใช้ Python 3.9 เป็น Base Image
FROM python:3.9-slim

# 2. ตั้งค่า Working Directory
WORKDIR /app

# 3. คัดลอกไฟล์ requirements.txt
COPY requirements.txt .

# 4. ติดตั้ง Dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. คัดลอกโค้ดและโมเดลทั้งหมด
COPY . .

# 6. บอกให้เปิด Port 8000
EXPOSE 8000

# 7. คำสั่งสำหรับรันแอป
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
