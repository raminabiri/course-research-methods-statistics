# منابع ماژول 09.06 — Population Attributable Fractions and Risk Attribution

تاریخ بررسی: ۲۸ دسامبر ۲۰۲۶. برای گزارش روش GBD، مقاله و ضمیمه دور ۲۰۲۳ را بر منابع قدیمی‌تر مقدم بدانید.

1. GBD 2023 Disease and Injury and Risk Factor Collaborators. Burden of 375 diseases and injuries, risk-attributable burden of 88 risk factors, and healthy life expectancy in 204 countries and territories, including 660 subnational locations, 1990–2023: a systematic analysis for the Global Burden of Disease Study 2023. *Lancet*. 2025;406(10513):1873–1922. doi:10.1016/S0140-6736(25)01637-X. https://pmc.ncbi.nlm.nih.gov/articles/PMC12535840/
   - مرجع اصلی برای ۸۸ عامل خطر، ۶۷۶ جفت خطر–پیامد، TMREL، PAF، مسیرهای میانجی‌گری و Burden-of-proof meta-regression در دور ۲۰۲۳.
2. World Health Organization. Environmental health: Estimations of attributable burden of disease due to a risk factor. https://www.who.int/news-room/questions-and-answers/item/environmental-health-estimations-of-attributable-burden-of-disease-due-to-a-risk-factor
   - توضیح روشن PAF، توزیع مواجهه، RR و counterfactual/TMREL.
3. GBD 2019 Risk Factors Collaborators. Global burden of 87 risk factors in 204 countries and territories, 1990–2019. *Lancet*. 2020;396:1223–1249. https://pmc.ncbi.nlm.nih.gov/articles/PMC7566194/
   - شرح فرمول‌های PAF در سطح سن، جنس، مکان و سال؛ برای فهم ساختار روش، نه جایگزین نسخه ۲۰۲۳.
4. Di Maso M, et al. Attributable fraction for multiple risk factors: Methods, interpretations, and examples. *Stat Methods Med Res*. 2020;29(3):854–865. doi:10.1177/0962280219848471. https://pubmed.ncbi.nlm.nih.gov/31074326/
   - روش‌ها و تفسیر attributable fraction برای عوامل متعدد.
5. Estimating and displaying population attributable fractions using the R package graphPAF. https://pmc.ncbi.nlm.nih.gov/articles/PMC11343908/
   - مرور عملی و روش‌شناختی joint PAF و محاسبات با مدل‌های آماری.
6. The methodology of quantitative risk assessment studies. https://pmc.ncbi.nlm.nih.gov/articles/PMC10821313/
   - بحث درباره تجمیع PAF و فرض استقلال عوامل.
7. WHO. Comparative Quantification of Health Risks: Global and Regional Burden of Disease Attributable to Selected Major Risk Factors. 2004. https://www.who.int/publications/i/item/9241580313
   - مرجع کلاسیک چارچوب ارزیابی خطر مقایسه‌ای.

## نکات استفاده از منابع
- فرمول دوحالتی را برای آموزش پایه به کار ببرید؛ برای عوامل پیوسته یا چندسطحی از فرمول عمومی با توزیع مواجهه و counterfactual استفاده کنید.
- برای TMREL، جفت‌های خطر–پیامد و mediation matrix، ضمیمه مقاله GBD 2023 را بخوانید.
- برای ادعای علّی، صرف گزارش PAF یا RR کافی نیست؛ طراحی مطالعات مبنا و کنترل مخدوش‌کنندگی را ارزیابی کنید.
- در منابع قدیمی‌تر، تعداد عوامل خطر، جفت‌های خطر–پیامد و روش‌ها ممکن است با دور ۲۰۲۳ تفاوت داشته باشند.
