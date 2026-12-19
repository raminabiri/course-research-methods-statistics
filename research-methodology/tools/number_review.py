"""List passages with numeric literals for a human source and calculation check."""
import json,re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
output=['# بازبینی عددهای درون درس','',
        '[نیاز به بازبینی: تطبیق سطر به سطر عددها با منبع و اجرای متناظر در R]','',
        'این فهرست برای بازبینی انسانی است. وجود عدد در اینجا نشانهٔ خطا نیست. شمارهٔ فصل، شناسه، زمان مطالعه، عنوان و نشانی کنار گذاشته می‌شوند. عددهای نوشته‌شده با حروف در این وارسی پیدا نمی‌شوند.','']
for f in sorted(root.glob('[01]*/manifest.json')):
    for lesson in json.loads(f.read_text())['lessons']:
        p=root/lesson['path']
        lines=p.read_text().split('## منابع و مطالعهٔ بیشتر')[0].splitlines()
        hits=[]
        for n,line in enumerate(lines,1):
            if line.startswith(('#','![','*شکل','پیش‌نیاز','شناسه','|---','<!--')):
                continue
            plain=re.sub(r'\]\([^)]*\)|M\d+-L\d+|https?://\S+','',line)
            if re.search(r'\d',plain):
                hits.append(str(n))
        if hits:
            output.append(f"- [{lesson['id']}](../{lesson['path']}) — سطرهای "+'، '.join(hits))
(root/'reports/number_review.md').write_text('\n'.join(output)+'\n')
