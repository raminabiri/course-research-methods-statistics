# منابع ماژول 09.09 — EAPC، Joinpoint و تجزیه بار بیماری

تاریخ بررسی پیوندها: ۲۸ دسامبر ۲۰۲۶

## منابع اصلی EAPC و روند

1. Esteban L, Clèries R, Gálvez J, et al. REGSTATTOOLS: freeware statistical tools for the analysis of disease population databases used in health and social studies. BMC Public Health. 2013;13:201. doi:10.1186/1471-2458-13-201. توضیح EAPC و مدل log-linear.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC3653818/

2. Quantifying temporal trends of age-standardized rates with odds. Population Health Metrics. 2018. بحث فرض تغییر ثابت در مقیاس لگاریتمی و محدودیت مدل متداول EAPC.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC6299543/

3. Fay MP, Tiwari RC, Feuer EJ, Zou Z. Estimating average annual percent change for disease rates without assuming constant change. Biometrics. 2006;62(3):847–854.  
   https://pubmed.ncbi.nlm.nih.gov/16984328/  
   DOI: 10.1111/j.1541-0420.2006.00528.x

4. REGSTATTOOLS EAPC methodology. توضیح محاسبه EAPC و تبدیل فاصله اطمینان شیب.  
   https://regstattools.iconcologia.net/stats/sart/eapc/eapc_method.pdf

## Joinpoint

5. National Cancer Institute. Joinpoint Regression Program — صفحه رسمی نرم‌افزار، نسخه‌ها، روش آزمون جایگشتی و مستندات.  
   https://surveillance.cancer.gov/joinpoint/

6. National Cancer Institute. Software Implementation and Windows command-line requirements. https://surveillance.cancer.gov/joinpoint/software.html and https://surveillance.cancer.gov/joinpoint/callable/  
   https://surveillance.cancer.gov/joinpoint/software.html

7. Kim HJ, Fay MP, Feuer EJ, Midthune DN. Permutation tests for joinpoint regression with applications to cancer rates. Stat Med. 2000;19:335–351.  
   DOI: 10.1002/(SICI)1097-0258(20000215)19:3<335::AID-SIM336>3.0.CO;2-Z

8. Khademioore S. joinpoint: Trend Analysis by Joinpoint Regression. CRAN package version 0.1.0. Published 2026 Dec 14. https://cran.r-project.org/web/packages/joinpoint/ . See also model-selection vignette: https://cran.r-project.org/web/packages/joinpoint/vignettes/model-selection.html  
   https://cran.r-project.org/web/packages/joinpoint/vignettes/model-selection.html

9. Clegg LX, et al. Estimating average annual percent change in trend analysis.  
   https://pmc.ncbi.nlm.nih.gov/articles/PMC2843083/

## Decomposition

10. GBD 2015 Mortality and Causes of Death Collaborators. Global, regional, and national life expectancy, all-cause mortality, and cause-specific mortality for 249 causes of death, 1980–2015. Lancet. 2016. روش تجزیه تغییر مرگ به رشد جمعیت، ساختار سنی و نرخ‌های اختصاصی.  
    https://pmc.ncbi.nlm.nih.gov/articles/PMC5388903/

11. Australian Institute of Health and Welfare. Drivers of change in disease burden. شرح کاربرد روش Das Gupta برای تجزیه عوامل تغییر بار.  
    https://www.aihw.gov.au/reports/burden-of-disease/abds-2018-interactive-data-disease-burden/contents/drivers-of-change-in-disease-burden

12. DasGuptR package documentation. شرح پیاده‌سازی روش استانداردسازی و تجزیه Das Gupta.  
    https://cran.r-project.org/web/packages/DasGuptR/

13. GBD 2021 cause-of-death analysis. شرح روش‌های GBD و گزارش تغییرات تعداد و نرخ در طول زمان.  
    https://pmc.ncbi.nlm.nih.gov/articles/PMC11126520/

## منابع تکمیلی برای تفسیر

14. National Cancer Institute. Joinpoint methodology and documentation.  
    https://surveillance.cancer.gov/joinpoint/

15. GBD 2015 decomposition paper. تأکید بر تفکیک رشد جمعیت، تغییر ساختار سنی و تغییر نرخ‌های اختصاصی سن.  
    https://www.sciencedirect.com/science/article/pii/S0140673616310121

## یادداشت ارزیابی منابع

- برای تعریف و فرمول EAPC از مقالات روش‌شناختی و مستندات محاسبه استفاده شده است.
- برای Joinpoint، مستندات رسمی NCI مرجع اصلی قابلیت‌ها و نسخه نرم‌افزار است. بسته R با نام `joinpoint` یک پیاده‌سازی جایگزین است و نباید بی‌بررسی معادل نرم‌افزار رسمی تلقی شود.
- برای تجزیه، روش Das Gupta انتخاب شده است؛ این روش با میانگین‌گیری متقارن اثر عوامل در ترتیب‌های جایگزینی مختلف، مسئله وابستگی به ترتیب را مدیریت می‌کند.
- مقادیر داده‌های تمرینی اسکریپت‌ها ساختگی‌اند و منبع علمی یا برآورد GBD محسوب نمی‌شوند.
