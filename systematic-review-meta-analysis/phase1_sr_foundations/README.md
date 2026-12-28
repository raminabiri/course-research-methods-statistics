# فاز ۱ — طراحی و اجرای مرور نظام‌مند

**مدت:** بر اساس ۱۳ ماژول آموزشی؛ زمان‌بندی نهایی پس از تکمیل همه‌ی ماژول‌ها تثبیت می‌شود.  
**پیش‌نیاز:** فاز ۰ (اپیدمیولوژی و آمار پایه، مدیریت منابع و آشنایی مقدماتی با R).  
**خروجی فاز:** پرونده‌ی توجیه و امکان‌پذیری مرور، پروتکل ثبت‌شدنی، راهبرد جست‌وجوی کامل، فایل غربالگری، فرم استخراج آزموده‌شده، ارزیابی خطر سوگیری و گزارش شفاف.

## منطق فاز

متاآنالیز فقط به اندازه‌ی مرور نظام‌مندی که زیر آن قرار دارد معتبر است. پیچیده‌ترین مدل آماری هم نمی‌تواند جست‌وجوی ناقص، غربالگری یک‌نفره، استخراج اشتباه یا انتخاب گزینشی پیامدها را جبران کند. این فاز از انتخاب نوع مرور و تدوین سؤال شروع می‌شود، پیش از شروع رسمی امکان‌پذیری و ارزش افزوده را می‌سنجد، سپس طراحی پروتکل و اجرای مرور را آموزش می‌دهد.

## معماری ۱۳ ماژولی

| کد | عنوان | پوشه‌ی آموزشی | وضعیت |
|---|---|---|---|
| P1-M01 | Types of Literature Reviews and Evidence Syntheses | [M01_review_types](M01_review_types/) | نوشته و توسعه‌یافته |
| P1-M02 | Formulating Research Questions: Frameworks and Applications | [M02_research_question](M02_research_question/) | نوشته و توسعه‌یافته |
| P1-M03 | Feasibility, Novelty and Research Gap Assessment | [M03_feasibility_novelty_research_gap](M03_feasibility_novelty_research_gap/) | نوشته و ثبت شده |
| P1-M04 | Eligibility Criteria and Study Selection Framework | [M04_eligibility_study_selection](M04_eligibility_study_selection/) | نوشته و ثبت شده |
| P1-M05 | Review Protocol Development | [M05_review_protocol](M05_review_protocol/) | نوشته و ثبت شده |
| P1-M06 | PROSPERO, OSF and Other Registration Platforms | [M06_registration](M06_registration/) | نوشته و ثبت شده |
| P1-M07 | PRISMA-P and Protocol Reporting | [M07_prisma_p_reporting](M07_prisma_p_reporting/) | نوشته و ثبت شده |
| P1-M08 | Team Organization, Reviewer Roles and Conflict Resolution | [M08_team_organization](M08_team_organization/) | نوشته و ثبت شده |
| P1-M09 | Systematic Literature Search | [M04_systematic_search](M04_systematic_search/) (مسیر قدیمی حفظ شده) | نوشته و ثبت شده |
| P1-M10 | Reference Management and Study Screening | پوشه‌ی قدیمی [M05_screening](M05_screening/)؛ انتقال/بازآرایی بعدی | برنامه‌ریزی‌شده |
| P1-M11 | Data Extraction and Data Management | پوشه‌ی قدیمی [M06_data_extraction](M06_data_extraction/)؛ انتقال/بازآرایی بعدی | برنامه‌ریزی‌شده |
| P1-M12 | Risk of Bias Assessment | پوشه‌ی قدیمی [M07_risk_of_bias](M07_risk_of_bias/)؛ انتقال/بازآرایی بعدی | برنامه‌ریزی‌شده |
| P1-M13 | Reporting, Critical Appraisal and Research Ethics | پوشه‌ی قدیمی [M08_reporting_appraisal](M08_reporting_appraisal/)؛ انتقال/بازآرایی بعدی | برنامه‌ریزی‌شده |

**نکته‌ی ساختاری:** پوشه‌های قدیمی M03 تا M08 هنوز نام‌گذاری هشت‌ماژولی قبلی را دارند. محتوای پروتکل، ثبت و گزارش‌دهی PRISMA-P در مسیرهای مستقل M05 تا M07 توسعه یافته‌اند؛ M08 سازمان تیم و M09 جست‌وجوی نظام‌مند در مسیرهای مربوط تکمیل شده‌اند؛ محتوای قدیمی حفظ می‌شود و هیچ فایل آموزشی موجودی صرفاً به دلیل تغییر معماری حذف نخواهد شد. پنج حوزه‌ی اجرای مرور نیز به M09 تا M13 نگاشت شده‌اند.

## مسیر یادگیری

```
M01 نوع سنتز
   ↓
M02 سؤال پژوهش
   ↓
M03 امکان‌پذیری، نوآوری و شکاف
   ↓
M04 معیارهای ورود و چارچوب انتخاب
   ↓
M05 پروتکل → M06 ثبت → M07 PRISMA-P → M08 سازمان تیم
   ↓
M09 جست‌وجو → M10 مدیریت منابع و غربالگری
   ↓
M11 استخراج و مدیریت داده → M12 خطر سوگیری
   ↓
M13 گزارش‌دهی، نقد و اخلاق
```

## منابع اصلی فاز

1. Higgins JPT, Thomas J, Chandler J, et al. (editors). *Cochrane Handbook for Systematic Reviews of Interventions*. Current version. Cochrane. https://training.cochrane.org/handbook/current
2. Page MJ, McKenzie JE, Bossuyt PM, et al. The PRISMA 2020 statement. *BMJ*. 2021;372:n71. https://doi.org/10.1136/bmj.n71
3. Aromataris E, Lockwood C, Porritt K, Pilla B, Jordan Z (editors). *JBI Manual for Evidence Synthesis*. https://jbi-global-wiki.refined.site/
4. Rethlefsen ML, Kirtley S, Waffenschmidt S, et al. PRISMA-S. *Systematic Reviews*. 2021;10:39. https://doi.org/10.1186/s13643-020-01542-z

## اجرای کدها

کدهای R هر ماژول در پوشه‌ی `code/` همان ماژول قرار می‌گیرند و با داده‌های [data/phase1](../data/phase1/) کار می‌کنند. بسته‌های نرم‌افزاری فقط در ماژول‌هایی آموزش داده می‌شوند که واقعاً به آن‌ها نیاز دارند؛ CMA و R دو مسیر نرم‌افزاری مستقل باقی می‌مانند.
