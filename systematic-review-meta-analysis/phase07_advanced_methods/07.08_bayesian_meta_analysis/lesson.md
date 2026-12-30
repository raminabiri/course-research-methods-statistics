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

## آزمایشگاه تکمیلی استنباط بیزی
### مدل مزدوج
با tau معلوم، w_i=1/(s_i²+tau²)، v_post=1/(1/v0+sum(w_i)) و m_post=v_post*(m0/v0+sum(w_i*y_i)). برای y=-.2,-.4، SE=.2، prior N(0,1)، tau=0، m=-.294118 و SD=.140028 است. CI 95% تقریبا (-.5686,-.0197)، P(mu<0)≈.9822 و P(RR<.8)≈.694 است. این احتمال‌ها مشروط بر tau ثابت‌اند.
### پیش‌بینی
با tau=.3، m=-.28169 و v=.06103؛ Var(theta_new)=v+tau²=.15103 و برای SE جدید .2، Var(y_new)=.19103. وقتی tau نامعلوم است، باید روی posterior مشترک mu,tau انتگرال گرفت؛ جایگذاری میانگین tau کافی نیست.
### prior و تشخیص
HalfNormal(.5) صدک 95 تقریبا .98 دارد. prior N(0,1.5²) برای logRR بازه 95% RR تقریبا .053 تا 18.92 دارد؛ گستردگی آن باید با دانش بالینی توجیه شود. prior predictive و posterior predictive اهداف متفاوت دارند. حساسیت scale tau=.2,.5,1 را بررسی کنید. در MCMC، Rhat، ESS، MCSE، divergence و trace plot را همزمان ارزیابی کنید.
### آزمایشگاه brms
اسکریپت code/brms_model.R مدل نرمال-نرمال با SE معلوم و اثر تصادفی مطالعه را روی داده مصنوعی اجرا می‌کند. نصب backend Stan لازم است. نتیجه فقط پس از اجرای واقعی و بررسی diagnostics قابل گزارش است. اسکریپت bayesmeta موجود روش انتگرال‌گیری عددی مستقل از MCMC است.

