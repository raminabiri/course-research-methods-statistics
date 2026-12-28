# P5-M22: آموزشی؛ اجرای گردش کار metaumbrella با دیتاست نمونه داخلی
# این مثال برای آموزش API است، نه تحلیل داده پژوهش واقعی.

if (!requireNamespace("metaumbrella", quietly = TRUE)) {
  install.packages("metaumbrella")
}

library(metaumbrella)

# داده نمونه منتشرشده همراه بسته
data("df.radua2019", package = "metaumbrella")

cat("Dataset dimensions:\n")
print(dim(df.radua2019))
cat("\nVariable names:\n")
print(names(df.radua2019))

# بررسی خطاهای قالب و هشدارهای احتمالی
checked <- view.errors.umbrella(x = df.radua2019)
print(checked)

# مثال مقاله معرفی بسته از ساختار چندسطحی استفاده می‌کند.
# اگر ساختار داده شما مستقل است، آرگومان mult.level را بی‌دلیل TRUE نکنید.
umb <- umbrella(x = df.radua2019, mult.level = TRUE)
print(umb)

# طبقه‌بندی از پیش تعریف‌شده Ioannidis-style
strat <- add.evidence(x = umb, criteria = "Ioannidis")
print(strat)

# نمودار جنگلی با اطلاعات طبقه‌بندی
forest(x = strat)

# برای تحلیل واقعی:
# 1) داده را طبق vignette رسمی قالب‌بندی کنید.
# 2) وابستگی اثرها و مطالعات مشترک را شناسایی کنید.
# 3) تنظیمات مدل و ESB را از پیش تعیین کنید.
# 4) نسخه R و بسته‌ها را ثبت کنید.
# 5) خروجی را با داده منبع و تحلیل مستقل کنترل کنید.
