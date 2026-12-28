# اجرای مثال بازتحلیل با metafor

## پیش‌نیاز
- R نصب‌شده؛
- بسته `metafor`.

نصب بسته در R:
```r
install.packages("metafor")
```

## اجرای اسکریپت
از ریشه پوشه ماژول 08.08 اجرا کنید:

```bash
Rscript code/reanalysis_metafor_demo.R
```

در صورت اجرا از مسیر دیگر، مسیر CSV را به‌عنوان آرگومان اول بدهید:

```bash
Rscript /path/to/reanalysis_metafor_demo.R /path/to/reanalysis_demo_data.csv
```

## ورودی
فایل پیش‌فرض:
`data/reanalysis_demo_data.csv`

این فایل فقط شامل یک برآورد logRR و SE برای هر Study_ID و یک outcome/comparison/timepoint است. تمام داده‌ها ساختگی‌اند.

## خروجی‌ها
در working directory:
- `reanalysis_forest_plot.pdf`
- `reanalysis_model_output.txt`

## محدودیت‌ها
اسکریپت برای آموزش یک تحلیل تک‌پیامدی و مستقل طراحی شده است. این کد:
- صحت علمی داده یا استقلال واقعی cohortها را اثبات نمی‌کند؛
- طرح‌های چندبازویی، خوشه‌ای یا crossover را اصلاح نمی‌کند؛
- چند پیامد یا زمان وابسته را مدل نمی‌کند؛
- جایگزین انتخاب مدل بر اساس پروتکل و سؤال بالینی نیست.

مدل REML با تعدیل Knapp–Hartung صرفاً انتخاب مثال آموزشی است. تعداد چهار مطالعه برای برآورد پایدار ناهمگنی یا prediction interval معمولاً محدود است؛ خروجی را به‌عنوان تمرین کدنویسی تفسیر کنید، نه نتیجه بالینی قابل اتکا.
