# فاز ۳ — مسیر مستقل نرم‌افزار CMA

سرفصل کل دوره: [00_admin/syllabus.md](../00_admin/syllabus.md)

این مسیر شامل ۱۶ ماژول آموزشی با شناسه‌های 5.1 تا 5.16 است. نام فنی مسیر `phase3_cma_track` برای سازگاری با معماری فعلی مخزن حفظ شده است؛ شماره‌گذاری آموزشی 5.x به‌معنای تغییر شماره فازهای کل دوره نیست.

## نقشه ماژول‌ها

| شناسه | عنوان | مسیر |
|---|---|---|
| 5.1 | Introduction to CMA, Installation, Interface and Project Management | [5.1_introduction-installation-interface](C01_environment_data_entry/5.1_introduction-installation-interface/) |
| 5.2 | Data Entry, Data Formats and Importing Study Results | [5.2_data-entry-import](C01_environment_data_entry/5.2_data-entry-import/) |
| 5.3 | Binary Outcome Meta-analysis in CMA | [5.3_binary-outcomes](C02_basic_meta_analysis/5.3_binary-outcomes/) |
| 5.4 | Continuous Outcome Meta-analysis in CMA | [5.4_continuous-outcomes](C02_basic_meta_analysis/5.4_continuous-outcomes/) |
| 5.5 | Effect Size Selection, Conversion and Verification | [5.5_effect-size-selection-conversion](C02_basic_meta_analysis/5.5_effect-size-selection-conversion/) |
| 5.6 | Fixed-effect and Random-effects Analysis | [5.6_fixed-random-effects](C02_basic_meta_analysis/5.6_fixed-random-effects/) |
| 5.7 | Heterogeneity, Tau² and Prediction Intervals | [5.7_heterogeneity-prediction-intervals](C03_forest_heterogeneity_subgroups/5.7_heterogeneity-prediction-intervals/) |
| 5.8 | Forest Plots and Statistical Output Interpretation | [5.8_forest-plots-output](C03_forest_heterogeneity_subgroups/5.8_forest-plots-output/) |
| 5.9 | Subgroup and Sensitivity Analyses | [5.9_subgroup-sensitivity](C03_forest_heterogeneity_subgroups/5.9_subgroup-sensitivity/) |
| 5.10 | Publication Bias and Small-study Effects | [5.10_publication-bias](C04_publication_bias_metaregression/5.10_publication-bias/) |
| 5.11 | Meta-regression in CMA | [5.11_meta-regression](C04_publication_bias_metaregression/5.11_meta-regression/) |
| 5.12 | Rare Events and Zero-cell Data | [5.12_rare-events-zero-cells](C05_prevalence_rare_multiple_outcomes/5.12_rare-events-zero-cells/) |
| 5.13 | Prevalence and Proportion Meta-analysis | [5.13_prevalence-proportions](C05_prevalence_rare_multiple_outcomes/5.13_prevalence-proportions/) |
| 5.14 | Multiple Outcomes, Multiple Groups and Advanced Data Structures | [5.14_multiple-outcomes-groups](C05_prevalence_rare_multiple_outcomes/5.14_multiple-outcomes-groups/) |
| 5.15 | Exporting Tables, Figures and Publication-ready Results | [5.15_export-reporting](C06_full_project/5.15_export-reporting/) |
| 5.16 | Complete CMA Research Project | [5.16_complete-cma-project](C06_full_project/5.16_complete-cma-project/) |

## پیش‌نیاز و استقلال مسیر

- پیش‌نیاز علمی: مبانی مرور نظام‌مند و نظریه آماری متاآنالیز (فازهای ۱ و ۲).
- پیش‌نیاز فنی: کار مقدماتی با فایل‌ها و صفحه‌گسترده‌ها.
- **یادگیری R، RStudio یا برنامه‌نویسی برای تکمیل این مسیر لازم نیست.**
- نصب و اجرای نرم‌افزار، وابستگی به سیستم‌عامل و مدیریت فایل پروژه در ماژول 5.1 بررسی می‌شود. مستندات عمومی CMA نسخه 4.0.0 را معرفی می‌کنند؛ سازگاری محیط اجرا باید پیش از استفاده عملی کنترل شود.

## قرارداد محتوای ماژول‌ها

هر ماژول باید این فایل‌ها را داشته باشد:
- `lesson.md`: درسنامه کامل با مبانی نظری، منطق آماری، راهنمای GUI با ذکر سطح اعتبارسنجی، تفسیر، محدودیت‌ها و خطاهای رایج.
- `references.md`: منابع علمی و مستندات رسمی قابل ردیابی.
- `videos.md`: منابع ویدئویی معتبر همراه با وضعیت بررسی پیوند و نسخه نرم‌افزار.
- `exercises.md`: تمرین‌های مفهومی و عملی با داده مشخص.
- `solutions.md`: پاسخ تشریحی و قابل بازتولید.

داده‌ها و تصاویر کمکی در صورت نیاز داخل پوشه همان ماژول نگهداری می‌شوند. کد R جزء الزامی مسیر CMA نیست.

## گروه‌بندی شش‌گانه

1. **C01 — محیط و داده:** ماژول‌های 5.1 تا 5.2
2. **C02 — تحلیل‌های پایه و اندازه اثر:** ماژول‌های 5.3 تا 5.6
3. **C03 — ناهمگنی و تحلیل‌های تکمیلی:** ماژول‌های 5.7 تا 5.9
4. **C04 — سوگیری انتشار و متارگرسیون:** ماژول‌های 5.10 تا 5.11
5. **C05 — داده‌های تخصصی و ساختارهای پیچیده:** ماژول‌های 5.12 تا 5.14
6. **C06 — گزارش‌دهی و پروژه نهایی:** ماژول‌های 5.15 تا 5.16

## اصل کنترل روش‌شناختی

CMA ابزار محاسباتی است، نه جایگزین طراحی مطالعه، انتخاب درست اندازه اثر یا قضاوت آماری. در موضوعاتی مانند داده‌های دارای صفر، رویدادهای نادر، وابستگی چند پیامد و مدل‌های پیچیده، دامنه پشتیبانی واقعی نرم‌افزار و فرض‌های روش باید مستند شود. در صورت ناکافی‌بودن CMA، محدودیت باید صریح گزارش شود و نباید خروجی نامناسب صرفاً برای تکمیل تمرین تولید شود.

## وضعیت تولید محتوا

- **5.1:** شش فایل اصلی ایجاد و وجود آن‌ها بررسی شده است؛ آزمون زنده GUI هنوز انجام نشده است.
- **5.2:** پنج فایل آموزشی اصلی و README ایجاد شده‌اند؛ درسنامه، منابع، ویدئوها، تمرین‌ها و پاسخ‌ها در مخزن قرار دارند. مسیرهای Import هنوز روی CMA 4.0.0 آزمون زنده نشده‌اند.
- **5.3 تا 5.16:** در انتظار تولید محتوا هستند.

وضعیت «ایجاد محتوا» با وضعیت «بازبینی علمی» و «آزمون عملی نرم‌افزار» یکسان نیست؛ این سه مرحله جداگانه پیگیری می‌شوند.
