# کدهای R — ماژول ۹.۱۰

پیش‌نیاز: R 4.2 یا بالاتر. `inequality_analysis.R` با توابع پایه R اجرا می‌شود:

```bash
Rscript inequality_analysis.R
```

اسکریپت `frontier_analysis.R` به بسته‌های `Benchmarking` و `frontier` نیاز دارد:

```r
install.packages(c("Benchmarking", "frontier"))
```

سپس `Rscript frontier_analysis.R` را اجرا کنید. همه داده‌ها ساختگی‌اند و نتیجه واقعی کشورها نیستند. خروجی DEA/SFA به انتخاب کشورها، ورودی/خروجی، شکل تابع و فرض‌ها وابسته است؛ رتبه‌بندی قطعی نسازید.