# 07.14 AI, Automation and Computational Evidence Synthesis
## 01–02 Architecture
از قواعد قطعی برای محاسبات و اعتبارسنجی، ML برای اولویت‌بندی، LLM برای پیشنهاد استخراج متن و Agent برای هماهنگی استفاده کنید. تصمیم نهایی ورود، RoB و انتشار انسانی است. استقلال Agent مزیت تضمین‌شده نیست.
## 03 Search
LLM پیشنهاد مترادف و MeSH می‌دهد؛ متخصص اطلاعات راهبرد را بازبینی می‌کند. API pagination، تاریخ جستجو، query، خطا و شناسه رکورد ثبت شود. شکست API معادل صفر نتیجه نیست. DOI و PMID شناسه گزارش‌اند، نه لزوماً مطالعه.
## 04 Text
TF-IDF=TF*[log((1+N)/(1+DF))+1] پیش از نرمال‌سازی. cosine=A.B/(norm(A)*norm(B)). شباهت معنایی معیار ورود نیست. tokenizer و vocabulary فقط روی training fit شوند.
## 05 Screening
Logistic regression p=1/(1+exp(-Xbeta)). Recall=TP/(TP+FN)، precision=TP/(TP+FP)، specificity=TN/(TN+FP). عدم توازن کلاس‌ها accuracy را گمراه‌کننده می‌کند. گروه‌بندی گزارش‌های یک مطالعه در تقسیم train/test ضروری است. threshold روی validation انتخاب شود؛ test مستقل برای ارزیابی نهایی. احتمال مدل وزن‌دار لزوماً calibrated نیست.
## 06 Active learning
چرخه label/train/rank/review؛ certainty sampling کشف موارد مرتبط، uncertainty sampling بهبود مدل. Recall واقعی بدون مرجع کامل معلوم نیست. WSS@R=R-fraction_screened_at_R؛ فقط با gold standard و تعریف روشن. توقف خودکار بدون روش معتبر ممنوع. ASReview برای اولویت‌بندی قابل بررسی است.
## 07 Extraction
JSON schema با study_id، report_id، outcome، timepoint، arm، events، total، source_quote و locator. مقدار نامعلوم null، نه صفر. بررسی events<=total، total>0 و جهت مقایسه. تطبیق نقل قول با متن شرط لازم نه کافی است؛ انسان باید معنای داده را تأیید کند. واحدها و denominator و گزارش‌های تکراری کنترل شوند.
## 08 RAG
Retrieve -> rerank -> grounded extraction -> validate. chunk با شناسه سند و صفحه؛ recall بازیابی جدا از دقت استخراج سنجیده شود. RAG hallucination را حذف نمی‌کند. متن مقاله داده غیرقابل اعتماد است؛ دستورهای داخل متن نباید اجرا شوند.
## 09 RoB
LLM فقط پیشنهاد شاهد و پاسخ signalling question می‌دهد؛ قضاوت مستقل انسانی طبق ابزار مناسب. ارزیابی outcome-specific و ثبت اختلاف. Cohen kappa و confusion matrix همراه با خطاهای مهم؛ توافق معادل صحت نیست.
## 10 Statistics
داده تأییدشده به R/Python منتقل شود. logRR=log((eT/nT)/(eC/nC)) و vi=1/eT-1/nT+1/eC-1/nC برای رخدادهای مثبت. zero events نیازمند راهبرد از پیش تعیین‌شده است. کد مدل REML در این ماژول داده مصنوعی غیرصفر را تحلیل می‌کند. LLM محاسبه‌گر نهایی نیست.
## 11 Validation
gold standard با دو ارزیاب و adjudication، split در سطح مطالعه، test خارجی در صورت امکان. گزارش recall/precision و CI، خطاهای عددی، provenance و هزینه/زمان. 95 از 100 recall=.95؛ عدم قطعیت با Wilson CI. استخراج exact match و خطای مطلق، نرخ abstention و citation validity جدا سنجیده شود. تغییر مدل یا prompt نیازمند بازاعتبارسنجی است.
## 12 Local Ollama
نمونه API محلی /api/chat با schema و temperature=0؛ مدل از متغیر محیطی تعیین می‌شود. خروجی JSON معتبر الزاماً علمی صحیح نیست. متن مصنوعی، عدم ارسال اطلاعات بیمار، timeout و توقف در خطا. نسخه API و مدل باید در محیط واقعی بررسی شوند.
## 13 Agents
state machine: ingest -> validate -> rank -> human_review -> extract -> human_approve -> analysis -> QA -> release. هر مرحله artifact و audit log دارد. هیچ Agent حق تغییر معیار ورود یا انتشار بدون تأیید ندارد. retry محدود و idempotency. ابزارهای دارای write access حداقل مجوز داشته باشند.
## 14 Ethics
حق نشر، محرمانگی، prompt injection، fabricated citations، مدل drift و disclosure. فایل خصوصی بدون مجوز به سرویس بیرونی ارسال نشود. داده و مدل و prompt و نسخه کد ثبت شود.
## 15 Project
داده آموزشی مصنوعی؛ screening demo فقط proof of concept و نه benchmark واقعی. اسکریپت استخراج قواعد قطعی را آزمون می‌کند؛ Ollama نمونه جداگانه است و خروجی آن به تحلیل خودکار وصل نیست. R فقط داده تأییدشده مصنوعی را تحلیل می‌کند. اجرای انسانی واقعی و اعتبارسنجی خارجی باقی است.
## 16 Exercises
۳۰ تمرین با پاسخ؛ پروژه نهایی طراحی gold standard، گزارش خطا، تحلیل و manifest. 
