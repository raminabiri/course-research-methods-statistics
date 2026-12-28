# منابع ماژول ۵.۷ — ناهمگنی، τ² و فاصله‌های پیش‌بینی

## منابع اصلی
1. **Deeks JJ, Higgins JP, Altman DG, McKenzie JE, Veroniki AA, Simmonds M; eds. Cochrane Handbook for Systematic Reviews of Interventions, Version 6.5.1. Chapter 10: Analysing data and undertaking meta-analyses. Cochrane; 2026 (last updated November 2026).** به‌ویژه بخش‌های 10.10.2 درباره ناهمگنی، 10.10.4.2 درباره تفسیر random-effects و 10.10.4.3 درباره prediction intervals.  
   https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-10

2. **McKenzie JE, Veroniki AA, van Valkenhoef G, Higgins JPT, Deeks JJ. Technical Supplement to Chapter 10: Statistical algorithms in Review Manager. Cochrane Handbook Version 6.5.1; 2026 (last updated October 2026).** فرمول‌ها و جزئیات محاسبات ناهمگنی و فاصله پیش‌بینی؛ در نسخه جاری، PI به روش CI انتخاب‌شده وابسته است (Wald-type: z و SE معمولی؛ HKSJ: t و SE تعدیل‌شده).  
   https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/technical-supplement-chapter-10-statistical-algorithms

3. **Borenstein M, Hedges LV, Higgins JPT, Rothstein HR. Introduction to Meta-Analysis. 2nd ed. Wiley; 2021.** مبانی ناهمگنی، τ²، I² و تفسیر مدل‌های random-effects.  
   https://www.wiley.com/en-us/Introduction+to+Meta+Analysis%2C+2nd+Edition-p-9781119558378

## مقالات روش‌شناختی کلیدی
4. Higgins JPT, Thompson SG, Deeks JJ, Altman DG. Measuring inconsistency in meta-analyses. *BMJ*. 2003;327:557–560. doi:10.1136/bmj.327.7414.557.  
   https://www.bmj.com/content/327/7414/557  
   مقاله پایه برای I² و محدودیت‌های آزمون Q.

5. Higgins JPT, Thompson SG, Spiegelhalter DJ. A re-evaluation of random-effects meta-analysis. *Journal of the Royal Statistical Society: Series A*. 2009;172(1):137–159. doi:10.1111/j.1467-985X.2008.00552.x.  
   بحث روش‌شناختی درباره تفسیر مدل اثرات تصادفی و عدم‌قطعیت.

6. Riley RD, Higgins JPT, Deeks JJ. Interpretation of random effects meta-analyses. *BMJ*. 2011;342:d549. doi:10.1136/bmj.d549.  
   https://www.bmj.com/content/342/bmj.d549  
   توضیح اهمیت تفسیر میانگین اثر در کنار پراکندگی اثرهای واقعی.

7. IntHout J, Ioannidis JPA, Rovers MM, Goeman JJ. Plea for routinely presenting prediction intervals in meta-analysis. *BMJ Open*. 2016;6:e010247. doi:10.1136/bmjopen-2015-010247.  
   https://bmjopen.bmj.com/content/6/7/e010247  
   بحث درباره فایده و محدودیت گزارش PI.

8. Veroniki AA, Jackson D, Viechtbauer W, et al. Methods to estimate the between-study variance and its uncertainty in meta-analysis. *Research Synthesis Methods*. 2016;7(1):55–79. doi:10.1002/jrsm.1164.  
   مرور روش‌های برآورد τ² و عدم‌قطعیت آن.

9. Higgins JPT, López-López JA. Reflections on the I-squared index for measuring inconsistency in meta-analysis. *Research Synthesis Methods*. Published online 29 December 2025.  
   https://www.cambridge.org/core/journals/research-synthesis-methods/article/reflections-on-the-isquared-index-for-measuring-inconsistency-in-metaanalysis/279F23176CF205BC820DCC6443A0E38F  
   بحث جدید درباره تفسیر نسبی I² و خطای رایج تعبیر آن به‌عنوان اندازه مطلق ناهمگنی.

## مستندات CMA
10. **CMA — Comparisons.** صفحه رسمی محصول درباره prediction intervals و نمایش توزیع اثرهای واقعی.  
    https://meta-analysis.com/pages/comparisons

11. **CMA — Technical Specifications.**  
    https://meta-analysis.com/pages/specs

12. **CMA — Software Updates.**  
    https://meta-analysis.com/pages/software_updates

**محدودیت نسخه:** صفحه مقایسه CMA ادعای وجود قابلیت PI در محصول را بیان می‌کند، اما این به‌تنهایی وجود همان گزینه در هر build از CMA 4.0.0 یا مسیر دقیق رابط کاربری را اثبات نمی‌کند. برای آموزش عملی، نسخه نصب‌شده باید آزمون شود.

## راهنمای استفاده
- برای تعریف و تفسیر PI، ابتدا Cochrane 10.10.4.3 را مطالعه کنید.
- برای تفسیر I²، مقاله Higgins et al. (2003) و مقاله 2025 را کنار هم بخوانید.
- برای عدم‌قطعیت τ²، مرور Veroniki et al. (2016) مرجع اصلی است.
- برای قابلیت نرم‌افزار، تنها مستندات نسخه و آزمون عملی قابل بازتولید را مبنا قرار دهید.
