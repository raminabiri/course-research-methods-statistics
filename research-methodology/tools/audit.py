from pathlib import Path
import re,json,os
os.chdir(Path(__file__).resolve().parents[1])
rows=['# ممیزی درس‌های فعال','','شمار واژه با جداسازی فاصله در متن خام درس، کد و داده بر پایهٔ فایل محلی ماژول، شکل بر پایهٔ تصویر پیوندشدهٔ موجود و بلوک مرمید، فیلم بر پایهٔ شناسهٔ یوتیوب و منبع بر پایهٔ مدخل فهرست منابع است. داده‌های مشترک ریشه جدا هستند. شمارش به معنی تأیید علمی نیست.','','|ماژول|درس|واژه|تمرین|پاسخ|کد|داده|شکل|فیلم|منبع|','|---|'+'---:|'*9]
missing=[]
unanswered=[]
def ids(path):
 p=Path(path)
 return set(re.findall(r'^###\s+`?(M\d+-L\d+-[BIA]\d+)',p.read_text(),re.M)) if p.is_file() else set()
for f in sorted(Path().glob('[01]*/manifest.json')):
 lessons=json.loads(f.read_text())['lessons']
 files=list(f.parent.rglob('*'))
 def count(ext):
  return sum(p.suffix.lower() in ext.split() for p in files)
 totals=[len(lessons),0,0,0,count('.r .sps .py'),count('.csv .tsv .sav .xlsx'),0,0,0]
 for l in lessons:
  p=Path(l['path'])
  s=p.read_text()
  e=ids(l['exercises_path'])
  a=ids(l['solutions_path'])
  unanswered.extend(sorted(e-a))
  pics={u for u in re.findall(r'!\[.*?\]\((.*?)\)',s) if (p.parent/u).is_file()}
  videos=set(re.findall(r'(?:youtu.be/|youtube.com/watch\?v=)([\w-]{11})',s))
  refs=re.findall(r'^(?:- |\d+\. )',s.partition('## منابع و مطالعهٔ بیشتر')[2].split('\n## ')[0],re.M)
  n=[len(pics)+s.count("```mermaid"),len(videos),len(refs)]
  for i,v in enumerate([0,len(s.split()),len(e),len(a&e),0,0,*n]): totals[i]+=v
  gaps=[t for t,v,b in zip(['شکل','فیلم','منبع','تمرین با پاسخ'],[*n,len(a&e)],[1,2,3,1]) if v<b]
  if gaps: missing.append('- '+l['id']+' — '+'، '.join(gaps))
 rows.append('|'+f.parent.name[:2]+'|'+'|'.join(map(str,totals))+'|')
Path('reports/gap_audit.md').write_text('\n'.join(rows+['','## زیر حد خواسته‌شده',*(missing or ['موردی پیدا نشد']),'','## تمرین بی‌پاسخ',*(unanswered or ['موردی پیدا نشد'])])+'\n')
print(len(missing),len(unanswered))
