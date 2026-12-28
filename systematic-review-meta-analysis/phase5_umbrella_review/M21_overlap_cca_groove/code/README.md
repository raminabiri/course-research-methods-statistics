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
