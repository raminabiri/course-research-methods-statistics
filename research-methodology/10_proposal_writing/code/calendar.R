# تقویم ساختگی برای تمرین وابستگی کارها
set.seed(42)
cat("gantt","    dateFormat YYYY-MM-DD","    section برنامه",
    paste("    طراحی فرم :a,",as.Date("2026-01-01"),", 3d",sep=""),
    "    بازخوانی :b, after a, 2d","    راهنمای ثبت :c, after a, 3d",
    "    تحویل :milestone, after b c, 0d",sep="\n")
# نمایش آفلاین همان تقویم در برنامهٔ دسکتاپ
labels <- c("طراحی فرم","بازخوانی","راهنمای ثبت","تحویل")
duration <- c(3,2,3,0)
start <- c(0,rep(duration[1],2),duration[1]+max(duration[2:3]))
x <- function(day) 50+day*90
out <- c('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" font-family="Tahoma,sans-serif" font-size="21" fill="#114550">',
         '<rect width="820" height="310" rx="14" fill="#f3fbfa"/>')
for (day in 0:max(start)) {
 out <- c(out,sprintf('<path d="M%d 52v235" stroke="#bfd3ce"/>',x(day)),
          sprintf('<text x="%d" y="35" text-anchor="middle">%s</text>',x(day),format(as.Date("2026-01-01")+day,"%m-%d")))
}
for (i in seq_along(labels)) {
 y <- i*57+24
 out <- c(out,sprintf('<text x="790" y="%d" text-anchor="end">%s</text>',y+7,labels[i]),
          if(duration[i]) sprintf('<rect x="%d" y="%d" width="%d" height="28" rx="5" fill="#16776e"/>',x(start[i]),y-14,duration[i]*90)
          else sprintf('<path transform="translate(%d %d)" d="M0 -16L16 0L0 16L-16 0Z" fill="#b14b1d"/>',x(start[i]),y))
}
dir.create("assets/figures",recursive=TRUE,showWarnings=FALSE)
writeLines(c(out,"</svg>"),"assets/figures/calendar.svg")
