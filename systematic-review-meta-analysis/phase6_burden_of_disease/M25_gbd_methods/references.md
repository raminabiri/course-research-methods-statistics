# P6-M25 — منابع علمی و رسمی

**اصل انتخاب منبع:** برای شرح روش یک چرخه GBD، مقاله اصلی همان چرخه و پیوست روش‌شناختی آن بر منابع عمومی قدیمی اولویت دارد. منابع کلاسیک زیر برای فهم منطق ابزارها مفیدند، اما نباید به‌عنوان توصیف قطعی آخرین نسخه استفاده شوند.

## 1. CODEm و مدل‌سازی علت مرگ
1. Foreman KJ, et al. Modeling causes of death: an integrated approach using CODEm. *Population Health Metrics*. 2012.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC3315398/  
   مقاله پایه برای منطق ensemble، ساخت مدل‌های مختلف و اعتبارسنجی خارج از نمونه.
2. IHME. CODEm-2010 repository.  
   https://github.com/ihmeuw/CODEm-2010  
   کد تاریخی مربوط به CODEm مورد استفاده در GBD 2010/2013؛ مخزن صراحتاً نسخه فعال توسعه جاری نیست و نباید معادل پیاده‌سازی فعلی تلقی شود.
3. GBD 2019 Diseases and Injuries Collaborators. Global burden of 369 diseases and injuries in 204 countries and territories, 1990–2019. *The Lancet*.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC7567026/  
   مروری بر نقش CODEm، ST-GPR و DisMod-MR در زنجیره GBD 2019.

## 2. DisMod-MR 2.1 و مدل‌سازی غیرکشنده
4. GBD 2021 Diseases and Injuries Collaborators. Global incidence, prevalence, years lived with disability (YLDs), DALYs, and HALE for 371 diseases and injuries in 204 countries and territories and 811 subnational locations, 1990–2021. *The Lancet*. 2024.  
   https://pmc.ncbi.nlm.nih.gov/articles/pmid/38642570/  
   شرح کاربرد DisMod-MR 2.1 برای برآوردهای غیرکشنده و سازگاری پارامترهای اپیدمیولوژیک.
5. Achoki T, et al. Technical description of DisMod-MR 2.1. *Journal of Epidemiology and Community Health*. 2022. Supplementary appendix.  
   https://jech.bmj.com/content/jech/early/2022/01/18/jech-2021-217480/DC1/embed/inline-supplementary-material-1.pdf  
   شرح روش‌شناختی ابزار و تحول نسخه‌های DisMod-MR.
6. IHME. GBD 2021 Data and Tools Guide.  
   https://www.healthdata.org/sites/default/files/2024-06/IHME_GBD_2021_DATA_TOOLS_GUIDE_06262024.pdf  
   راهنمای اصطلاحات و ابزارهای داده GBD 2021؛ برای درک مدل‌ها و عدم‌قطعیت.

## 3. CRA، PAF و TMREL
7. WHO. Environmental health: Estimations of attributable burden of disease due to a risk factor.  
   https://www.who.int/news-room/questions-and-answers/item/environmental-health-estimations-of-attributable-burden-of-disease-due-to-a-risk-factor  
   توضیح رسمی اجزای CRA، PAF، بار پایه، TMREL و الزامات علی.
8. Ezzati M, et al. Comparative quantification of mortality and burden of disease attributable to selected risk factors. In: *Global Burden of Disease and Risk Factors*. World Bank/NCBI Bookshelf.  
   https://www.ncbi.nlm.nih.gov/books/NBK11813/  
   مبانی محاسبه PAF و مفهوم خلاف‌واقع.
9. GBD 2013 Risk Factors Collaborators. Global, regional, and national comparative risk assessment of 79 behavioural, environmental, and occupational, and metabolic risks. *The Lancet*. 2015.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC4685753/  
   منبع مهم برای CRA، TMREL و برآورد بار منتسب.
10. GBD 2017 Risk Factors Collaborators. Global, regional, and national comparative risk assessment of 84 behavioural, environmental, and occupational, and metabolic risks. *The Lancet*. 2018.  
    https://pmc.ncbi.nlm.nih.gov/articles/PMC6227755/  
    مثال گسترده از محاسبه بار منتسب در سطح سن، جنس، مکان و سال.

## 4. عدم‌قطعیت و مستندات چرخه
11. IHME. Protocol for the Global Burden of Disease Study.  
    https://www.healthdata.org/sites/default/files/files/Projects/GBD/GBD_Protocol.pdf  
    اصول کلی استانداردسازی داده، اعتبارسنجی، انتشار عدم‌قطعیت و محصولات GBD. برای جزئیات یک چرخه، نسخه پروتکل همان چرخه را بیابید.
12. IHME. GBD 2023 Data and Tools Guide.  
    https://healthdata.org/research-analysis/about-gbd/gbd-data-and-tools-guide  
    راهنمای رسمی ابزارها و داده‌های GBD 2023.
13. IHME. Global Burden of Disease (GBD) — study overview and citation guidance.  
    https://healthdata.org/research-analysis/about-gbd  
    صفحه رسمی برای شناسایی آخرین چرخه منتشرشده و استناد به آن.

## 5. راهنمای استفاده انتقادی
- منبع کلاسیک CODEm برای فهم منطق روش است، نه اثبات اینکه جزئیات کد/الگوریتم در آخرین چرخه ثابت مانده است.
- برای DisMod-MR 2.1، مقاله چرخه و appendix مربوط به همان چرخه را کنار مقاله فنی بخوانید.
- برای PAF، تعریف عامل خطر، RR، توزیع مواجهه و TMREL را برای هر risk–outcome pair جداگانه بررسی کنید.
- تعداد drawها، شیوه محاسبه UI و جزئیات انتخاب مدل را از چرخه مربوط استخراج کنید؛ اعداد GBD 2017 یا 2021 را به چرخه بعدی تعمیم ندهید.
- تاریخ دسترسی و نسخه منبع را در مقاله یا پروژه ثبت کنید.
