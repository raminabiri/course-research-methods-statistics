"""List missing, blank or duplicate answer headings for active exercises."""
import json,re
from pathlib import Path
from collections import Counter
root=Path(__file__).resolve().parents[1]
def sections(key):
    path=root/lesson[key]
    if not path.is_file():
        return Counter()
    return Counter(i for i,body in re.findall(
        r'^### (M\d+-L\d+-[BIA]\d+)[ \t]*\n(.*?)(?=^##? |^### |<!-- COURSE_NAV|\Z)',
        path.read_text(),re.M|re.S) if body.strip())
issues=[]
for file in sorted(root.glob('[01]*/manifest.json')):
    for lesson in json.loads(file.read_text())['lessons']:
        questions=sections('exercises_path')
        answers=sections('solutions_path')
        for key in sorted(set(lesson['exercise_ids'])|questions.keys()|answers.keys()):
            if questions[key]!=1 or answers[key]!=1:
                issues.append(f"- {key} — تمرین {questions[key]}، پاسخ {answers[key]}")
        for level in 'BIA':
            if not any('-'+level in i for i in questions):
                issues.append(f"- {lesson['id']} — سطح {level} یافت نشد")
print('\n'.join(issues) or 'همهٔ تمرین‌های فعال پاسخ دارند و هر سه سطح پیدا شد.')
raise SystemExit(bool(issues))
