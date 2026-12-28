# 05.13 — Prevalence and Proportion Meta-analysis

## هدف ماژول
آموزش اصول سنتز آماری شیوع و نسبت‌های تک‌گروهی، از تعریف estimand و استخراج numerator/denominator تا انتخاب روش، تبدیل، back-transformation، ناهمگنی و گزارش نتیجه.

## پیش‌نیازها
- 05.02 Data Entry, Data Formats and Importing Study Results
- 05.04 Continuous Outcome Meta-analysis in CMA
- 05.05 Effect Size Selection, Conversion and Verification
- 05.06 Fixed-effect and Random-effects Analysis
- 05.07 Heterogeneity, Tau² and Prediction Intervals
- 05.12 Rare Events and Zero-cell Data

## فایل‌ها
- [درسنامه](lesson.md)
- [منابع](references.md)
- [ویدئوها و منابع دیداری](videos.md)
- [تمرین‌ها](exercises.md)
- [پاسخ‌نامه تشریحی](solutions.md)

## خروجی‌های یادگیری
فراگیر باید بتواند:
1. شیوع نقطه‌ای، دوره‌ای و مادام‌العمر را از incidence و risk متمایز کند.
2. صورت، مخرج، جمعیت هدف، زمان و تعریف مورد را کنترل کند.
3. روش خام، logit، arcsine، Freeman–Tukey و GLMM را از نظر فرض‌ها و محدودیت‌ها مقایسه کند.
4. صفر و صد درصد را بدون دستکاری داده خام مدیریت کند.
5. مدل و ناهمگنی را در بستر تفاوت‌های واقعی جمعیت‌ها تفسیر کند.
6. برآورد تجمیعی و CI/PI را با محدودیت‌های آن گزارش کند.

## اعتبارسنجی CMA
این ماژول مستقل از R است. وجود قابلیت خاص برای single-proportion meta-analysis، نوع تبدیل‌ها، GLMM یا مسیر منوی مشخص در CMA 4.0.0 تا زمان آزمون روی نصب واقعی تأیید نشده است. درسنامه درباره روش‌شناسی صحبت می‌کند و پشتیبانی نرم‌افزاری را مفروض نمی‌گیرد.

## داده‌های آموزشی
تمام داده‌های تمرین‌ها ساختگی‌اند و صرفاً برای آموزش محاسبات و استدلال استفاده می‌شوند.
