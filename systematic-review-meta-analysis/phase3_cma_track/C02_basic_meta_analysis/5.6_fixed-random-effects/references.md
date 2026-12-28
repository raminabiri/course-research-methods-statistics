# منابع ماژول ۵.۶ — مدل اثر ثابت و اثرات تصادفی

## منابع اصلی و جاری
1. **Cochrane Handbook for Systematic Reviews of Interventions, Chapter 10: Analysing data and undertaking meta-analyses.** به‌ویژه بخش 10.3 درباره inverse-variance، fixed-effect و random-effects؛ بخش 10.10.4 درباره مدل اثرات تصادفی، انتخاب مدل، تفسیر و محدودیت تعداد کم مطالعات.  
   https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-10

2. **Cochrane Statistical Methods Programmed in MetaView — Statistical algorithms for Chapter 10.** فرمول‌های وزن‌دهی، مدل تصادفی و روش‌های برآورد واریانس بین‌مطالعه‌ای.  
   https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/technical-supplement-chapter-10-statistical-algorithms

3. **Borenstein M, Hedges LV, Higgins JPT, Rothstein HR. Introduction to Meta-Analysis. 2nd ed. Wiley; 2021.** مبانی مدل‌های ثابت و تصادفی، وزن‌دهی و تفسیر ناهمگنی.  
   https://www.wiley.com/en-us/Introduction+to+Meta+Analysis%2C+2nd+Edition-p-9781119558378

## مقالات روش‌شناختی
4. DerSimonian R, Laird N. Meta-analysis in clinical trials. *Controlled Clinical Trials*. 1986;7(3):177–188. doi:10.1016/0197-2456(86)90046-2.  
   مقاله کلاسیک برآوردگر گشتاوری DL؛ نباید به‌عنوان تنها یا همیشه بهترین روش معرفی شود.

5. Veroniki AA, Jackson D, Viechtbauer W, et al. Methods to estimate the between-study variance and its uncertainty in meta-analysis. *Research Synthesis Methods*. 2016;7(1):55–79. doi:10.1002/jrsm.1164.  
   مرور روش‌های برآورد τ² و عدم‌قطعیت آن.

6. Langan D, Higgins JPT, Jackson D, Bowden J, Veroniki AA, Kontopantelis E, et al. A comparison of heterogeneity variance estimators in simulated random-effects meta-analyses. *Research Synthesis Methods*. 2019;10(1):83–98. doi:10.1002/jrsm.1316.  
   برای مقایسه عملکرد برآوردگرها در سناریوهای شبیه‌سازی‌شده؛ مقاله گزارش می‌کند که عملکرد روش‌ها به ساختار داده وابسته است و REML در سناریوهای بررسی‌شده توصیه شده است.

7. Hartung J, Knapp G, Sinha BK. Statistical Meta-Analysis with Applications. Wiley; 2008.  
   مرجع روش‌شناختی برای روش‌های تعدیل فاصله اطمینان در متاآنالیز.

## مستندات نرم‌افزار CMA
8. **CMA — Technical Specifications.**  
   https://meta-analysis.com/pages/specs

9. **CMA — Software Updates.**  
   https://meta-analysis.com/pages/software_updates

10. **CMA — Requirements.**  
    https://meta-analysis.com/pages/requirements

11. **CMA — Comprehensive Meta-Analysis Tour.**  
    https://meta-analysis.com/pages/comprehensive_meta-analysis_tour

**محدودیت استنادی:** صفحات عمومی CMA برای آشنایی با محصول مفیدند، اما در این بازنویسی مدرک کافی برای نسبت‌دادن تمام برآوردگرهای τ² یا روش‌های CI جدید به CMA 4.0.0 در دست نیست. بنابراین این ماژول آنها را به‌عنوان روش‌های آماری عمومی معرفی می‌کند و قابلیت انتخاب در CMA را تأیید نمی‌کند.

## راهنمای استفاده از منابع
- برای تعریف مدل‌ها و تفسیر نتایج، ابتدا به Cochrane Chapter 10 رجوع کنید.
- برای جزئیات روش برآورد τ² و عدم‌قطعیت آن، مقالات روش‌شناختی را مطالعه کنید.
- برای قابلیت‌های واقعی نرم‌افزار، فقط مستندات نسخه مشخص و آزمون عملی قابل بازتولید را مبنا قرار دهید.
- آستانه‌های رایج I² را به‌عنوان قانون تصمیم‌گیری به کار نبرید.
