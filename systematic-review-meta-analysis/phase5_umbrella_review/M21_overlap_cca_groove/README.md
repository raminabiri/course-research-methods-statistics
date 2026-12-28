# P5-M21 — هم‌پوشانی مطالعات اولیه، CCA و GROOVE

**وضعیت:** نسخه آموزشی همراه با مجموعه‌داده ساختگی و مسیر تحلیل بازتولیدپذیر تکمیل شد؛ اعتبارسنجی با مرورهای واقعی و اجرای مستقل فایل رسمی GROOVE همچنان لازم است.

## هدف ماژول
آموزش ساخت ماتریس استنادی، شناسایی گزارش‌های متعدد یک مطالعه، محاسبه Corrected Covered Area (CCA)، تحلیل زوجی و استفاده از GROOVE. همچنین مدیریت مرورهای هم‌پوشان و بازتحلیل متاآنالیزها بدون دوباره‌شماری داده‌های مطالعات اولیه پوشش داده می‌شود.

## فایل‌ها
- [lesson.md](lesson.md) — درسنامه کامل
- [exercises.md](exercises.md) — تمرین‌های مرحله‌ای
- [solutions.md](solutions.md) — پاسخ تشریحی
- [references.md](references.md) — منابع علمی و مستندات ابزار
- [videos.md](videos.md) — منابع آموزشی و طرح ویدئوهای داخلی
- [code/README.md](code/README.md) — راهنمای اجرای کد آموزشی
- [code/overlap_cca.py](code/overlap_cca.py) — محاسبه CCA کلی و زوجی با Python
- [code/example_matrix.csv](code/example_matrix.csv) — ماتریس نمونه برای آزمون اسکریپت
- [code/build_practice_matrix.py](code/build_practice_matrix.py) — ساخت ماتریس از داده‌های رابطه‌ای گزارش/مطالعه/مرور
- [data/practice_case/README.md](data/practice_case/README.md) — راهنمای مجموعه‌داده عملی ساختگی
- [data/practice_case/](data/practice_case/) — داده‌های مرورها، گزارش‌ها و مطالعات اولیه

## پیش‌نیازها
- P5-M18: مبانی آمبرلا ریویو و طراحی پروتکل
- P5-M19: جست‌وجو، انتخاب و مدیریت مرورها
- P5-M20: ارزیابی روش‌شناختی و خطر سوگیری
- آشنایی با اندازه اثر و مبانی متاآنالیز

## خروجی مورد انتظار
دانشجو باید بتواند ماتریس استنادی قابل ممیزی بسازد، CCA کلی و زوجی را محاسبه کند، خروجی GROOVE را کنترل کند، راهبرد مدیریت مرورهای هم‌پوشان پیشنهاد دهد و امکان بازتحلیل داده سطح مطالعه را ارزیابی کند.

## هشدار روش‌شناختی
CCA شاخص توصیفی هم‌پوشانی است؛ نه شاخص کیفیت مرور، نه شاخص قطعیت شواهد و نه اصلاح‌کننده وابستگی آماری. هم‌پوشانی بالا به‌تنهایی دلیل حذف مرور نیست. برآوردهای تجمیعی مرورهای دارای مطالعات مشترک نباید مانند داده‌های مستقل در متاآنالیز جدید ترکیب شوند.

## منابع محوری
- Cochrane Handbook, Chapter V: https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-v
- Pérez-Bracchiglione et al. GROOVE (2022): https://doi.org/10.1002/jrsm.1557
- Hennessy & Johnson, CCA guidance: https://pmc.ncbi.nlm.nih.gov/articles/PMC8555740/