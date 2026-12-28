# Search Log Template — 08.03
# الگوی ثبت و ممیزی جست‌وجو

> برای هر پایگاه یا منبع یک ردیف مستقل ثبت کنید. راهبرد را دقیقاً همان‌طور که اجرا شده نگه دارید؛ آن را پس از اجرا بازنویسی یا خلاصه نکنید.

## A. مشخصات جست‌وجو

| فیلد | مقدار |
|---|---|
| Project ID | [شناسه پروژه] |
| Protocol version | [نسخه] |
| Database/source | [نام پایگاه/منبع] |
| Platform/interface | [مثلاً PubMed، Ovid، Elsevier] |
| Search date | [YYYY-MM-DD] |
| Searcher | [نام/شناسه] |
| Search purpose | [اکتشافی/نهایی/به‌روزرسانی/استنادی] |
| Coverage date | [در صورت اعمال] |
| Language limits | [هیچ/شرح و توجیه] |
| Other limits | [شرح و توجیه] |
| Number retrieved | [تعداد] |
| Export format | [RIS/NBIB/CSV/Other] |
| Raw export filename | [نام فایل] |
| File checksum/version | [در صورت استفاده] |

## B. راهبرد کامل اجراشده

~~~text
[Paste exact search strategy here]
~~~

## C. Known-item testing

| Reference review | DOI/PMID/identifier | Expected relevant? | Retrieved? | اگر بازیابی نشد، بررسی/اقدام |
|---|---|---|---|---|
| [مرور مرجع 1] | [شناسه] | بله | بله/خیر | [شرح] |
| [مرور مرجع 2] | [شناسه] | بله | بله/خیر | [شرح] |

## D. Search peer review (در صورت انجام)
- Reviewer:
- Date:
- PRESS checklist used/version:
- Issues identified:
- Corrections made:
- Final approval/status:

## E. اجرای مجدد یا اصلاحات

| Version | Date | Change | Reason | Result count | Raw export |
|---|---|---|---|---:|---|
| 1 | [تاریخ] | [شرح] | [دلیل] | [تعداد] | [فایل] |

## F. جست‌وجوی تکمیلی

| Method | Seed review/source | Platform | Date | Scope/stop rule | Records identified | Export/log |
|---|---|---|---|---|---:|---|
| Backward citation | [مرور مبنا] | [منبع] | [تاریخ] | [دامنه] | [تعداد] | [فایل] |
| Forward citation | [مرور مبنا] | [منبع] | [تاریخ] | [دامنه] | [تعداد] | [فایل] |
| Grey literature | [وبگاه/مخزن] | [رابط] | [تاریخ] | [عبارت/قاعده توقف] | [تعداد] | [فایل] |

## G. کنترل نهایی
- [ ] نام پایگاه و پلتفرم دقیق ثبت شده است.
- [ ] تاریخ جست‌وجو ثبت شده است.
- [ ] راهبرد کامل و دقیق ذخیره شده است.
- [ ] محدودیت‌ها و فیلترها توجیه شده‌اند.
- [ ] آزمون مرورهای مرجع انجام یا دلیل عدم امکان آن ثبت شده است.
- [ ] تعداد نتایج با فایل خام تطبیق داده شده است.
- [ ] فایل خام بدون ویرایش حفظ شده است.
- [ ] خطاها و اجرای مجدد ثبت شده‌اند.
- [ ] جست‌وجوهای تکمیلی مستند شده‌اند.

**توجه:** این log برای ممیزی جست‌وجو است؛ فرم deduplication و غربالگری در 08.04 نگهداری می‌شود.
