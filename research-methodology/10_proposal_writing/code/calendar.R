# تقویم ساختگی برای تمرین وابستگی کارها
set.seed(42)
cat("gantt","    dateFormat YYYY-MM-DD","    section برنامه",
    paste("    طراحی فرم :a,",as.Date("2026-01-01"),", 3d",sep=""),
    "    بازخوانی :b, after a, 2d","    راهنمای ثبت :c, after a, 3d",
    "    تحویل :milestone, after b c, 0d",sep="\n")
