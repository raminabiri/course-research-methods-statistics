<div dir="rtl">

# آموزش روش پژوهش در علوم پزشکی و زیستی

دوره‌ای فارسی با لحن آکادمیک برای دانشجویان، پژوهشگران بالینی و زیستی و راهبران پژوهش. هر درس با سه سطح مقدماتی، متوسط و پیشرفته طراحی می‌شود؛ تمرین‌ها و پاسخ‌های تشریحی با شناسهٔ مشترک در پوشه‌های جدا قرار می‌گیرند.

## دریافت نرم‌افزار دسکتاپ

[انتشارهای نرم‌افزار](https://github.com/raminabiri/course-research-methods-statistics/releases) فایل‌های آمادهٔ نصب را، پس از ساخت هر نسخه، در بخش **Assets** نشان می‌دهد. برای ویندوز فایل `*-setup.exe` و برای لینوکس فایل `.deb` یا `.AppImage` همان انتشار را بردارید. [راهنمای نصب، آیکون، فونت و ساخت از منبع](desktop/README.md) · [خروجی ساخت لینوکس و ویندوز در GitHub Actions](https://github.com/raminabiri/course-research-methods-statistics/actions/runs/46503910464#artifacts)

برای انتقال نوشته‌ها و پیشرفت، از «نشان‌ها و یادداشت‌ها» فایل پشتیبان JSON بگیرید و روی کامپیوتر دوم آن را بازیابی کنید. فایل نصب محتوای آموزشی را همراه دارد.

## دریافت درس‌ها و داده‌ها

- **بدون Git**، [فایل ZIP شاخهٔ اصلی](https://github.com/raminabiri/course-research-methods-statistics/archive/refs/heads/main.zip) را بگیرید و پس از بازکردن، وارد پوشهٔ `research-methodology` شوید.
- **با Git**، می‌توانید پوشهٔ همین دوره را جدا دریافت کنید.

```sh
git clone --depth 1 --filter=blob:none --sparse https://github.com/raminabiri/course-research-methods-statistics.git
cd course-research-methods-statistics
git sparse-checkout set research-methodology
```

داده‌های مشترک در [پوشهٔ داده‌ها](data/)، دادهٔ تحلیل در [ماژول ۸](08_data_management_analysis/data/README.md) و دادهٔ ساختگی پروژهٔ پایانی در [کارگاه فاز ۱۶](16_capstone_project/workshop/README.md) هستند. برای انتقال متن، داده و پاسخ‌ها، کل پوشهٔ `research-methodology` را کپی کنید تا پیوندهای درونی برقرار بمانند.

[واژه‌نامهٔ انگلیسی–فارسی](GLOSSARY_EN_FA.md) هر مدخل درس را یک‌بار با برابر فارسی، توضیح و پیوند درس مرتبط می‌آورد. [واژه‌نامه و شیوهٔ نگارش نویسنده](glossary.md) مرجع انتخاب برابرهاست.

## مسیر دوره

برای آغاز، [نقشهٔ دوره](curriculum/README.md) یا درس نخست را باز کنید. در هر ماژول از لایهٔ مقدماتی شروع کنید و پس از حل نمونه، به سنجش فرض‌ها در لایهٔ پیشرفته برسید. «پاسخ‌ها» پس از حل تمرین خوانده شوند.

| ماژول | موضوع | درس | تمرین | پاسخ‌ها |
| --- | --- | ---: | ---: | --- |
| ۱ | [مبانی شناخت و پرسش پژوهش](01_foundations/README.md) | ۴ | ۴۵ | [پاسخ‌ها](solutions/01_foundations/README.md) |
| ۲ | [جست‌وجو، مرور و ارزیابی شواهد](02_literature_review/README.md) | ۴ | ۱۵ | [پاسخ‌ها](solutions/02_literature_review/README.md) |
| ۳ | [طراحی مطالعه در پزشکی و زیست‌شناسی](03_study_designs/README.md) | ۷ | ۲۴ | [پاسخ‌ها](solutions/03_study_designs/README.md) |
| ۴ | [خطا، سوگیری و علیت](04_bias_confounding_causality/README.md) | ۳ | ۱۲ | [پاسخ‌ها](solutions/04_bias_confounding_causality/README.md) |
| ۵ | [اندازه‌گیری و ابزار گردآوری داده](05_measurement_questionnaire/README.md) | ۳ | ۱۲ | [پاسخ‌ها](solutions/05_measurement_questionnaire/README.md) |
| ۶ | [نمونه‌گیری در علوم پزشکی و زیستی](06_sampling/README.md) | ۶ | ۷۲ | [پاسخ‌ها](solutions/06_sampling/README.md) |
| ۷ | [تعیین حجم نمونه و توجیه کفایت داده](07_sample_size_power/README.md) | ۶ | ۲۴ | [پاسخ‌ها](solutions/07_sample_size_power/README.md) |
| ۸ | [مدیریت داده و برنامهٔ کوتاه تحلیل](08_data_management_analysis/README.md) | ۳ | ۱۵ | [پاسخ‌ها](solutions/08_data_management_analysis/README.md) |
| ۹ | [اخلاق و درستکاری پژوهش](09_ethics_integrity/README.md) | ۳ | ۱۲ | [پاسخ‌ها](solutions/09_ethics_integrity/README.md) |
| ۱۰ | [نوشتن پروپوزال و پروتکل](10_proposal_writing/README.md) | ۲ | ۹ | [پاسخ‌ها](solutions/10_proposal_writing/README.md) |
| ۱۱ | [گزارش‌دهی و انتشار](11_reporting_publication/README.md) | ۴ | ۲۱ | [پاسخ‌ها](solutions/11_reporting_publication/README.md) |
| ۱۲ | [تأمین مالی پژوهش](12_research_grants/README.md) | ۲ | ۲۷ | [پاسخ‌ها](solutions/12_research_grants/README.md) |
| ۱۳ | [مدیریت پروژه و پژوهش](13_project_research_management/README.md) | ۳ | ۵۴ | [پاسخ‌ها](solutions/13_project_research_management/README.md) |
| ۱۴ | [تفکر نقادانه و فرهنگ کار پژوهشی](14_psychology_sociology_of_researchers/README.md) | ۲ | ۱۸ | [پاسخ‌ها](solutions/14_psychology_sociology_of_researchers/README.md) |
| ۱۵ | [علم باز، داده و هوش مصنوعی](15_open_science_tools_ai/README.md) | ۳ | ۲۷ | [پاسخ‌ها](solutions/15_open_science_tools_ai/README.md) |
| ۱۶ | [پروژهٔ پایانی](16_capstone_project/README.md) | ۲ | ۱۸ | [پاسخ‌ها](solutions/16_capstone_project/README.md) |


[واژه‌نامهٔ نویسنده](glossary.md) · [شیوه‌نامهٔ نگارش](STYLE_GUIDE.md) · [دفتر منابع و فیلم‌ها](references/README.md) · [گزارش پیشرفت](PROGRESS.md)

## خواندن درس‌ها در نسخهٔ آموزشی

از یک موقعیت پزشکی یا زیستی آغاز می‌کنیم، مفهوم را با زبان روشن باز می‌کنیم و سپس نام علمی و فرمول را می‌آوریم. هر درس نمونهٔ گام‌به‌گام و پرسش کوتاه با بازخورد دارد. بخش پیشرفته را می‌توانید پس از فهم لایه‌های نخست بخوانید.

پایین صفحه‌های جاری، پیوندهای صفحهٔ پیشین و صفحهٔ پسین مسیر خواندن را نشان می‌دهند. [گزارش بازنویسی آموزشی](reports/teaching_revision.md) شرح تغییرها را ثبت کرده است.

## دامنه و وضعیت

نقشهٔ دوره مسیرهای بالینی، سلامت، سلولی، مولکولی، حیوانی، اُمیکس، کیفی و آمیخته را پوشش می‌دهد. آموزش آمار کوتاه و پشتیبان طراحی پژوهش است؛ نمونه‌گیری و تعیین حجم نمونه دو محور مفصل دوره‌اند. آموزش جامع آمار به داشبورد جداگانهٔ نویسنده تعلق دارد.

متن ماژول‌های ۱ تا ۱۶ آمادهٔ بازبینی است: ۵۷ درس و ۴۰۵ تمرین با پاسخ تشریحی. هر ۱۶ ماژول با شیوه‌نامهٔ جاری نوشته یا بازبینی آموزشی شده‌اند. ماژول نمونه‌گیری یک پروندهٔ پیوسته برای دنبال کردن تصمیم‌ها از ساخت چارچوب تا گزارش طرح دارد. پیش‌نویس‌های قدیمی ماژول‌های ۸ تا ۱۱ حذف شدند.

کد درس‌نامهٔ دسکتاپ در `desktop/` است. مطالعه، تمرین و نگهداری پیشرفت برای کار آفلاین طراحی شده‌اند. متن آمادهٔ پرسش از ChatGPT داخل درس‌ها قابل کپی است.

## ساختار فایل‌ها

- برنامهٔ Tauri و React در `desktop/`.
- نقشه و شناسه‌های درس‌ها در `curriculum/`.
- درس، تمرین، منابع و کد آموزشی در پوشهٔ هر ماژول.
- پاسخ‌های تشریحی در `solutions/`.
- گزارش‌ها و نسخه‌های پیشین در `reports/` و `archive/`.

## بررسی محتوای این مرحله

```bash
python3 _tools/check_curriculum.py
Rscript --vanilla 06_sampling/code/check_sampling.R
Rscript --vanilla 06_sampling/code/sampling.R
Rscript --vanilla 08_data_management_analysis/code/analysis.R
Rscript --vanilla 11_reporting_publication/code/reporting.R
python3 16_capstone_project/workshop/summarize.py
```

بررسی نخست ساختار، پیوندهای درونی، شناسه‌ها و نثر تازه را وارسی می‌کند و فایل‌ها را تغییر نمی‌دهد. بررسی R به دادهٔ ساختگی همراه پروژه وابسته است و اینترنت یا نصب بسته نمی‌خواهد. SPSS در این محیط اجرا نشده است. گزارش، دامنهٔ واقعی بررسی منابع و فیلم‌ها را جدا نشان می‌دهد.

## انتشار

درس‌های آماده در [پوشهٔ روش پژوهش در GitHub](https://github.com/raminabiri/course-research-methods-statistics/tree/main/research-methodology) روی شاخهٔ main قرار گرفتند. مخزن عمومی است. وضعیت بازبینی علمی و مجوز انتشار در گزارش پیشرفت آمده است.

<!-- COURSE_NAV_START -->

---

[صفحهٔ پیشین: نقشهٔ جامع آموزش روش پژوهش در علوم پزشکی و زیستی](curriculum/README.md) · [فهرست](README.md) · [صفحهٔ پسین: ماژول ۱: مبانی شناخت و پرسش پژوهش](01_foundations/README.md)

<!-- COURSE_NAV_END -->

</div>
