# ممیزی منبع و ثبت تغییرات — فاز 03

تاریخ بررسی: 2026-12-29. مخزن: `raminabiri/course-research-methods-statistics`، شاخهٔ `main`.

## فایل‌های بررسی‌شده
- `research-methodology/04_bias_confounding_causality/README.md`، `lesson.md` و `manifest.json`
- `lessons/01_error_bias.md`، `02_confounding_effect_modification.md`، `03_dags_target_estimand.md`، `04_validity_transportability.md`
- `exercises.md` و `exercises/{01,02,03,04}_exercises.md`
- `solutions.md` و `research-methodology/solutions/04_bias_confounding_causality/{01,02,04}_solutions.md`
- `resources/{glossary,references,videos,catalog.json}`
- `code/{confounding.R,lesson_checks.R}`؛ فهرست فایل‌ها، README و استاندارد `manifest` بررسی شد.
- `research-methodology/curriculum/README.md`، `archive/2026-11-27/04_bias_confounding_causality/lesson.md`، `archive/2026-11-15/before_teaching_revision/{PROJECT_REQUIREMENTS,STYLE_GUIDE}.md`، `reports/{gap_audit,teaching_revision}.md`.

بررسی متن کامل همهٔ منابع بیرونی و اجرای آزمایشی کدهای R در این نوبت انجام نشده؛ لینک‌ها باید در ممیزی انتشار بازآزمایی شوند.

## وضعیت موجود
محتوای فعال پیشین سه درس رسمی (M04-L01، M04-L02، M04-L04) داشت؛ فایل M04-L03 فقط به درس ادغام‌شده ارجاع می‌داد. تفکیک سه مفهومِ خطا، سوگیری و علیت و ماژول مستقل برای ارزیابی نقادانه وجود نداشت. منابع علمی پایه و مثال‌های محاسباتی خوب بودند اما پراکندگی درس‌ها و پرش‌های مفهومی مانع مسیر منظم از پایه تا پیشرفته می‌شدند. اسکریپت `code/confounding.R` به `data/survey_data.csv` وابسته است و بدون بررسی وجود داده نباید اجرای موفق آن ادعا شود.

## اصلاح‌های مفهومی
- تفکیک دقیق random error، systematic error، precision، accuracy، trueness و uncertainty.
- تفکیک selection و information bias از محدودیت نمایندگی نمونه؛ افزودن publication bias، selective reporting و خطاهای تشخیصی.
- هشدار دربارهٔ اینکه خطای طبقه‌بندی غیرافتراقی *همیشه* به سمت تهی نمی‌رود.
- تفکیک مخدوش‌گر، میانجی، برخوردگر و تعدیل‌گر اثر؛ اثر مقیاس و non-collapsibility.
- جداشدن DAG، counterfactual، target trial و فرض‌های شناسایی در ماژول 03.05.
- تفکیک تعمیم و انتقال، و افزودن جدول تصمیم‌گیری برای ارزیابی نقادانه.
- اعتبار مفهومی پاسخ‌های قبلی با بازنویسی مسائل محاسباتی حفظ شده است؛ این مجموعه جایگزین خودکار فایل‌های پیشین نیست.

## مدیریت تغییر
این نسخه در مسیر جدید `research-methodology/phase_03_research_validity/` قرار دارد و پوشهٔ تاریخی `04_bias_confounding_causality` را تغییر نمی‌دهد. برای ادغام در معماری نهایی، باید نقشهٔ جامع دوره، ناوبری، manifestها و ارجاع‌های ماژول قبلی به‌صورت یک تغییر هماهنگ بازبینی شوند. صرف تغییر عدد 04 به 03 در تمام مخزن خطر شکستن پیوند و هم‌پوشانی با `03_study_designs` دارد.

## محدودیت آموزشی
این مجموعه یک بازنویسی فشردهٔ علمی با شش ماژول و درس‌های مستقل است؛ برای ادعای کتاب درسی کاملِ سطح متخصص، نمونه‌های مطالعاتی بیشتری، اجرای کد، منابع تخصصی تکمیلی، بررسی همتای علمی و آزمون آموزشی نیاز است. این محدودیت به معنی تکمیل نهایی علمی یا تایید منابع و ویدئوها نیست.

## ممیزی ساختاری 2026-12-30
شش فایل آموزشی مجدداً دریافت شدند. شمارش تقریبی بر اساس فاصله: 1808،2264،1471،1276،1853،1613؛ مجموع 10285. تعداد بخش‌های شماره‌دار 90 است، شامل کارگاه و تمرین؛ نه 90 درس کامل. عمق متن برای استاندارد دانشگاهی موردنظر ناکافی است. نسخه هنوز پیش‌نویس است. ممیزی علمی خط‌به‌خط، اجرای R، بررسی منابع و فیلم، تکمیل تمرین‌های مستقل و ادغام ناوبری باز هستند. پوشه تاریخی حفظ شود.
