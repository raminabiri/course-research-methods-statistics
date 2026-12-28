# کد آموزشی CCA

نیازمندی: Python 3.9 یا جدیدتر؛ فقط کتابخانه استاندارد Python لازم است.

اجرا از ترمینال:
python3 overlap_cca.py example_matrix.csv

ذخیره خروجی زوجی:
python3 overlap_cca.py example_matrix.csv --pairs-output pairwise_cca.csv

قالب CSV:
- ستون اول Study_ID
- ستون‌های بعدی شناسه مرورها
- مقادیر فقط 0 یا 1
- هر Study_ID فقط یک بار

این اسکریپت آموزشی است و structural missingness، وزن‌دهی یا تشخیص گزارش‌های تکراری را خودکار مدیریت نمی‌کند. هر سطر باید از نظر هویت مطالعه بررسی شده باشد. خروجی جایگزین GROOVE یا داوری انسانی نیست.


## کارگاه داده رابطه‌ای

برای ساخت ماتریس از داده‌های خام رابطه‌ای:

```bash
cd ../data/practice_case
python3 ../../code/build_practice_matrix.py
python3 ../../code/overlap_cca.py evidence_matrix.csv --pairs-output pairwise_cca.csv
```

اسکریپت `build_practice_matrix.py` سه فایل CSV را می‌خواند، Report_ID را به Study_ID نگاشت می‌کند و عضویت تکراری یک مطالعه در یک مرور را فقط یک بار در ماتریس می‌شمارد. دو خروجی تولید می‌کند: ماتریس 0/1 برای محاسبه Python و ماتریس 0/1/X برای انتقال به فایل Excel رسمی GROOVE.

ماتریس 0/1/X را به `overlap_cca.py` ندهید؛ این اسکریپت فقط 0 و 1 را می‌پذیرد. محاسبه CCA تعدیل‌شده با structural missingness در این کد پیاده‌سازی نشده است.
