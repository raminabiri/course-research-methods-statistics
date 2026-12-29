# 07.08 — Bayesian Meta-analysis
## هدف
تعریف likelihood و prior، محاسبه posterior، تفسیر credible interval و prediction و تحلیل حساسیت.
## مدل
y_i|theta_i~N(theta_i,s_i^2)، theta_i|mu,tau~N(mu,tau^2). پس y_i|mu,tau~N(mu,s_i^2+tau^2). prior مستقل mu~N(0,1.5^2) و tau~HalfNormal(.5) برای مثال log RR فرضی است؛ مقیاس prior باید با دانش موضوعی سازگار باشد. posterior متناسب با likelihood ضربدر prior است.
## مثال تحلیلی
با tau ثابت و prior mu~N(m0,v0)، واریانس posterior برابر 1/(1/v0+sum 1/(s_i^2+tau^2)) و میانگین برابر این واریانس ضربدر (m0/v0+sum y_i/(s_i^2+tau^2)) است. برای y=-.2,-.4 و SE=.2,.2، tau=0 و prior N(0,1)، میانگین=-15/51=-.2941 و SD=sqrt(1/51)=.1400. این مثال tau را ثابت می‌گیرد و عدم قطعیت ناهمگنی را لحاظ نمی‌کند.
## محاسبه
bayesmeta برای مدل نرمال-نرمال از انتگرال‌گیری عددی استفاده می‌کند و MCMC نیست. در brms/Stan مدل‌های پیچیده‌تر با MCMC اجرا می‌شوند. R-hat نزدیک 1 (معمولاً کمتر از 1.01)، ESS مناسب، نبود divergence و trace plot را بررسی کنید؛ هیچ معیار منفردی تضمین صحت نیست. افزایش adapt_delta جایگزین بازپارامتردهی و بررسی مدل نیست.
## تفسیر
credible interval 95% با فرض مدل و prior حاوی 95% جرم posterior است. احتمال RR<1 با احتمال کاهش خطر بر اساس مدل برابر است، نه اثبات اثر بالینی. predictive distribution برای theta_new عدم قطعیت mu و tau و ناهمگنی را لحاظ می‌کند. برای y_new خطای نمونه‌گیری نیز اضافه می‌شود.
## حساسیت
prior predictive check: قبل از داده بررسی کنید prior چه اثرهایی را محتمل می‌داند. HalfNormal با scale .2,.5,1 را مقایسه کنید؛ در مطالعات کم prior tau اهمیت بیشتری دارد. posterior predictive check با داده تکرارشده و آماره مناسب انجام شود. Bayes factor به prior حساس است و با posterior probability یکسان نیست.
## اجرا
کد bayesmeta روی داده مصنوعی log RR اجرا می‌شود. کد brms مستقل نیازمند backend Stan است. مدل Gaussian با se شناخته‌شده و random intercept مطالعه، مدل نرمال-نرمال را بازنمایی می‌کند. prior و diagnostic را گزارش کنید؛ خروجی اجرا نشده عدد واقعی نیست.

