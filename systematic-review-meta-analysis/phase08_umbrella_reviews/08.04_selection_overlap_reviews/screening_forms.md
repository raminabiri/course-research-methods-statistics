# 08.04 — Screening Forms and Audit Templates
# فرم‌های غربالگری و ممیزی

## 1. Screening decision form
| فیلد | مقدار/تعریف |
|---|---|
| Record_ID | شناسه رکورد |
| Reviewer_ID | شناسه ارزیاب |
| Protocol_version | نسخه پروتکل |
| Decision | Retrieve / Exclude / Unclear |
| Exclusion_reason | دلیل مشخص، در صورت حذف |
| Decision_date | تاریخ |
| Note | توضیح کوتاه |

## 2. Full-text assessment form
| فیلد | مقدار/تعریف |
|---|---|
| Report_ID | شناسه گزارش |
| Record_ID | رکورد مرتبط |
| Full_text_status | Retrieved / Not retrieved |
| Reviewer_A_decision | Include / Exclude / Not assessed |
| Reviewer_B_decision | Include / Exclude / Not assessed |
| Consensus_decision | Include / Exclude / Not assessed |
| Primary_exclusion_reason | یک دلیل اصلی |
| Secondary_note | توضیح تکمیلی |
| Decision_date | تاریخ تصمیم |

## 3. Suggested exclusion categories
1. نوع انتشار نامناسب یا مرور تکمیل‌نشده؛
2. مرور نظام‌مند نیست؛
3. جمعیت خارج از دامنه؛
4. زیرگروه هدف جداشدنی نیست؛
5. مداخله/مواجهه خارج از دامنه؛
6. مقایسه‌گر خارج از دامنه، اگر الزامی باشد؛
7. پیامد/موضوع خارج از دامنه؛
8. طرح مطالعات اولیه نامناسب؛
9. گزارش همراه است، نه مرور مستقل؛
10. دلیل دیگر که در پروتکل تعریف شده است.

از «Other» فقط با توضیح روشن استفاده کنید. برای هر گزارش حذف‌شده یک دلیل اصلی انتخاب کنید.

## 4. Deduplication log
| Duplicate_Record_ID | Canonical_Record_ID | Duplicate_Type | Evidence | Action | Reviewer | Date |
|---|---|---|---|---|---|---|
| [ID] | [ID] | Exact/Near/Uncertain | [DOI, title, author...] | Retain/link/remove | [ID] | [Date] |

## 5. Report-review linkage table
| Report_ID | Record_ID | Review_ID | Report role | Evidence for linkage | Decision |
|---|---|---|---|---|---|
| [RP-ID] | [R-ID] | [U-ID] | Main/secondary/protocol/update | [shared protocol/search/studies/cross-reference] | Link/separate/pending |

## 6. Amendment log
| Amendment_ID | Date | Protocol version | Change | Reason | Stage already completed? | Impact/mitigation |
|---|---|---|---|---|---|---|
| [A01] | [Date] | [v1 to v2] | [Change] | [Reason] | Yes/No | [Impact] |

## 7. Inter-reviewer disagreement log
| Record/Report ID | Reviewer A | Reviewer B | Disagreement type | Resolution | Third reviewer? | Final decision |
|---|---|---|---|---|---|---|
| [ID] | [Vote] | [Vote] | [Criterion] | [Rationale] | Yes/No | [Decision] |

## 8. PRISMA count worksheet
| مرحله | تعداد | واحد شمارش | منبع محاسبه |
|---|---:|---|---|
| Records identified from databases | [n] | Record | فایل‌های خام |
| Records identified from other sources | [n] | Record | log منابع |
| Duplicate records removed | [n] | Record | dedup log |
| Records screened | [n] | Record | داده پس از dedup |
| Records excluded | [n] | Record | screening decisions |
| Reports sought for retrieval | [n] | Report | فهرست درخواست متن کامل |
| Reports not retrieved | [n] | Report | retrieval log |
| Reports assessed for eligibility | [n] | Report | full-text form |
| Reports excluded | [n] | Report | دلایل حذف متن کامل |
| Reports of included reviews | [n] | Report | linkage table |
| Included reviews | [n] | Review | Review_ID یکتا |

## 9. حداقل قواعد داده
- رأی خام هر ارزیاب را overwrite نکنید.
- تصمیم توافقی در ستون جدا ثبت شود.
- Not retrieved با Exclude یکسان نیست.
- یک Review_ID می‌تواند چند Report_ID داشته باشد.
- شناسه‌ها در تمام فایل‌ها ثابت بمانند.
- تاریخ‌ها با قالب ISO 8601 ثبت شوند.
