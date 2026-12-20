"""Find numeric passages and link lesson-level evidence without declaring claims verified."""
import json
import re
from pathlib import Path

root = Path(__file__).resolve().parents[1]
output = [
    "# بازبینی عددهای درون درس", "",
    "[نیاز به بازبینی: تطبیق سطر به سطر عددها با منبع و اجرای متناظر در R]", "",
    "شماره‌ها به سطرهای فایل Markdown پیش از فهرست منابع اشاره دارند. وجود پیوند به خروجی به معنی تأیید تک‌تک عددهای آن درس نیست. عددهای نوشته‌شده با حروف در این وارسی پیدا نمی‌شوند.", "",
    "|درس|سطرهای دارای رقم|کد و خروجی موجود در درس|",
    "|---|---|---|",
]
for manifest in sorted(root.glob("[01]*/manifest.json")):
    for lesson in json.loads(manifest.read_text())["lessons"]:
        path = root / lesson["path"]
        body = path.read_text().split("## منابع و مطالعهٔ بیشتر")[0]
        hits = []
        for n, line in enumerate(body.splitlines(), 1):
            if line.startswith(("#", "![", "*شکل", "پیش‌نیاز", "شناسه", "|---", "<!--")):
                continue
            plain = re.sub(r"\]\([^)]*\)|M\d+-L\d+|https?://\S+", "", line)
            plain = re.sub(r"^\s*\d+[.)]\s+", "", plain)
            if re.search(r"\d", plain):
                hits.append(str(n))
        links = []
        for target in dict.fromkeys(re.findall(r"\]\(([^()\s]+\.(?:R|txt))\)", body)):
            if "://" in target:
                continue
            file = (path.parent / target).resolve()
            if file.is_file() and root in file.parents:
                links.append(f"[{file.name}](../{file.relative_to(root).as_posix()})")
        rows = "، ".join(hits) or "رقمی پیدا نشد"
        evidence = " · ".join(links) or "پیوند مستقیم پیدا نشد"
        output.append(f"|[{lesson['id']}](../{lesson['path']})|{rows}|{evidence}|")
(root / "reports/number_review.md").write_text("\n".join(output)+"\n")
