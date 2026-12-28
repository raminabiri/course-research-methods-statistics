# کدهای R — ماژول 09.14

## وضعیت
این پوشه یک اسکریپت ممیزی ساختاری برای CSV خروجی GBD دارد. هنوز فایل واقعی پروژه در مخزن قرار نگرفته است. داده‌های پروژه فقط پس از انتخاب موضوع، استخراج واقعی و تکمیل manifest اضافه می‌شوند.

## نیازمندی‌ها
- R نسخه 4.3 یا بالاتر
- بسته‌های `readr` و `dplyr`

```r
install.packages(c("readr", "dplyr"))
```

## اجرا
از ریشه پروژه:
```bash
Rscript code/01_import_audit.R data/raw/gbd_export.csv
```
یا مسیر خروجی اختصاصی بدهید:
```bash
Rscript code/01_import_audit.R data/raw/gbd_export.csv outputs/audit/run_01
```

اسکریپت وجود ستون `val` را الزامی می‌داند، اما ابعاد کلیدی را از ستون‌های موجود تشخیص می‌دهد و در صورت نبودن بعضی ابعاد هشدار می‌دهد. ستون‌های Cause و Risk هر دو در ساخت کلید در نظر گرفته می‌شوند؛ ستون Draw نیز در صورت وجود وارد کلید می‌شود.

## خروجی‌ها
- `imported_data_copy.csv`
- `csv_parse_issues.csv`
- `numeric_conversion_issues.csv`
- `missing_summary.csv`
- `duplicate_keys.csv`
- `invalid_ui_rows.csv`
- `negative_estimates_flagged.csv`
- `column_names.txt`
- `audit_summary.txt`

هیچ ردیفی خودکار حذف یا اصلاح نمی‌شود. ورودی خام دست‌نخورده می‌ماند و خروجی هر اجرا در پوشه جدید ذخیره می‌شود تا فایل قبلی بازنویسی نشود. این اسکریپت ممیزی ساختاری است، نه اعتبارسنجی علمی برآورد GBD. اجرای آن در این بازنویسی تأیید نشده است.
