"""Create the offline app catalog from the published course."""
import json
import re
import shutil
import sys
import unicodedata
from collections import defaultdict
from pathlib import Path

APP = Path(__file__).resolve().parents[1]
ROOT = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else APP.parent
ASSETS = APP / "public/course"
PERSIAN = re.compile(r"[آابپتثجچحخدذرزژسشصضطظعغفقکگلمنوهی]")
GLOSSARY = re.compile(r"^## واژه‌نامه[^\n]*\n(.*?)(?=^## |\Z)", re.M | re.S)
ATTRIBUTIONS = {"درس", "شناسهٔ درس", "ID"}
MEDIA = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".svg", ".csv", ".tsv",
         ".pdf", ".r", ".sps", ".py", ".txt", ".xlsx", ".json"}
EXERCISE = re.compile(r"^### (M\d{2}-L\d{2}-[BIA]\d{2})\s*$", re.M)


def load(name):
    return json.loads((ROOT / name).read_text(encoding="utf-8"))


def clean(value):
    return re.sub(r"\s+", " ", re.sub(r"[*`]", "", value)).strip()


def normalized(value):
    return re.sub(r"[\s\u200c-]+", "", unicodedata.normalize("NFKC", value)
                  .casefold().translate(str.maketrans("يكى", "یکی")))


def entries(text):
    """Read both Persian-first and English-first glossary tables."""
    layout = None
    for line in text.splitlines():
        if not line.startswith("|"):
            layout = None
            continue
        cells = [clean(cell) for cell in line.strip().strip("|").split("|")]
        if len(cells) < 2:
            continue
        first, second = cells[:2]
        if any(token in second.casefold() for token in ("english", "انگلیسی")):
            layout = "fa-en"
            continue
        if second in {"معنا", "تعریف"}:
            layout = "en-fa"
            continue
        if not layout or not re.search("[A-Za-z]", line) or "---" in first:
            continue
        if layout == "fa-en" and PERSIAN.search(first) and not PERSIAN.search(second):
            third = cells[2] if len(cells) > 2 else ""
            yield first, second, third if PERSIAN.search(third) and third not in ATTRIBUTIONS else ""
        elif layout == "en-fa" and not PERSIAN.search(first) and PERSIAN.search(second):
            yield "", first, second


def explanation(text, term):
    chunks = re.split(r"\n{2,}", GLOSSARY.split(text, maxsplit=1)[0])
    pattern = re.compile(re.escape(term).replace("\u200c", r"[\u200c ]"), re.I)
    choices = []
    for chunk in chunks:
        if chunk.startswith(("#", "|", "<", "```")) or not PERSIAN.search(chunk):
            continue
        value = clean(chunk).lstrip("- ")
        for sentence in re.split(r"(?<=[.!؟])\s+", value):
            if pattern.search(sentence) and 28 <= len(sentence) <= 330 and "[" not in sentence:
                score = 2 * bool(re.search(r"یعنی|می‌گوییم|می‌نامیم|نام دارد|به معنای|تعریف", sentence))
                score += bool(re.search(r" است[.؛،]?$", sentence))
                choices.append((score, -len(sentence), sentence))
    return max(choices, default=(0, 0, ""))[2]


def split_exercises(text):
    pieces = EXERCISE.split(text.split("<!-- COURSE_NAV_START -->")[0])
    result = {}
    for i in range(1, len(pieces), 2):
        body = re.split(r"^## سطح |^\[(?:صفحهٔ همراه|متن درس|بازگشت|پاسخ‌های)", pieces[i + 1],
                        maxsplit=1, flags=re.M)[0].strip()
        result[pieces[i]] = re.sub(r"</?div[^>]*>", "", body).strip()
    return result


def main():
    manifest = load("curriculum/manifest.json")["lessons"]
    paths = {row["path"] for row in manifest}
    nav = load("curriculum/navigation.json")["pages"]
    folders = sorted({p.split("/")[0] for p in paths})
    sections = [ROOT / f for f in folders + ["data", "solutions", "curriculum", "references", "reports"]]
    pages = {}
    # Substitute only the exact teaching calendar, keeping other Mermaid blocks intact.
    calendar = ROOT / "10_proposal_writing/code/calendar.txt"
    calendar_md = "```mermaid\n" + calendar.read_text(encoding="utf-8").strip() + "\n```" if calendar.exists() else None
    assets = set()
    for path in [ROOT / "README.md", ROOT / "glossary.md", ROOT / "STYLE_GUIDE.md",
                 ROOT / "PROJECT_REQUIREMENTS.md", ROOT / "PROGRESS.md"]:
        pages[path.name] = path.read_text(encoding="utf-8")
    for section in sections:
        for p in sorted(section.rglob("*")):
            if not p.is_file() or any(q.startswith(".") for q in p.relative_to(ROOT).parts):
                continue
            relative = p.relative_to(ROOT).as_posix()
            if p.suffix.lower() == ".md":
                pages[relative] = p.read_text(encoding="utf-8")
                if calendar_md and calendar_md in pages[relative] and p.parent.name == "lessons":
                    pages[relative] = pages[relative].replace(
                        calendar_md,
                        "![پس از طراحی، بازخوانی و نوشتن راهنما موازی پیش می‌روند و تحویل به هر دو وابسته است](../../10_proposal_writing/assets/figures/calendar.svg)",
                    )
            elif p.suffix.lower() in MEDIA:
                assets.add(relative)
    if ASSETS.exists():
        shutil.rmtree(ASSETS)
    ASSETS.mkdir(parents=True)
    for name in sorted(assets):
        target = ASSETS / name
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / name, target)

    senses = defaultdict(list)
    for fa, en, desc in entries(pages["glossary.md"]):
        senses[normalized(en)].append((fa, en, desc, ""))
    modules = {}
    lessons = []
    for lesson in manifest:
        mid = lesson["module"]
        path = lesson["path"]
        markdown = pages[path]
        section = GLOSSARY.search(markdown)
        if section:
            for fa, en, desc in entries(section[1]):
                senses[normalized(en)].append((fa, en, desc or explanation(markdown, fa or en), path))
        ids = [key for level in ("beginner", "intermediate", "advanced")
               for key in lesson["exercise_ids"][level]]
        ex_path = lesson.get("exercises_path")
        sol_path = lesson.get("solutions_path")
        exercise = split_exercises(pages[ex_path]) if ex_path else {}
        solution = split_exercises(pages[sol_path]) if sol_path else {}
        if set(ids) != set(exercise) or set(ids) != set(solution):
            raise ValueError(f"Exercise and solution mismatch: {path}")
        lessons.append({**lesson, "exercises": [
            {"id": key, "question": exercise[key], "answer": solution[key]} for key in ids
        ]})
        mod = modules.setdefault(mid, {"id": mid, "title": lesson["module_title"],
                                      "path": path.split("/")[0] + "/README.md"})
        mod.setdefault("lessons", []).append(lesson["id"])

    overrides_path = APP / "scripts/glossary_definitions.json"
    overrides = json.loads(overrides_path.read_text(encoding="utf-8"))
    glossary = []
    for key, group in senses.items():
        course_rows = [row for row in group if row[3]]
        best = next((row for row in group if row[0]), group[0])
        fa, en, short_label, _ = best
        authored = next((d for a, _, d, p in group if d and not p), "")
        override = overrides.get(en, "")
        if isinstance(override, list):
            fa, override = override
        if not course_rows and not authored and not override:
            continue
        contexts = [d for _, _, d, p in course_rows if d]
        desc = override or authored or (contexts[0] if contexts else "")
        glossary.append({"en": en, "fa": fa or (short_label if 0 < len(short_label) < 44 else ""),
                         "aliases": list(dict.fromkeys(a for a, _, _, _ in group if a and a != fa)),
                         "description": desc,
                         "lessons": list(dict.fromkeys(p for _, _, _, p in course_rows))})
    glossary.sort(key=lambda row: row["en"].casefold())
    catalog = {"modules": list(modules.values()), "lessons": lessons,
               "pages": pages, "navigation": nav, "assets": sorted(assets), "glossary": glossary}
    (APP / "src/course.generated.json").write_text(
        json.dumps(catalog, ensure_ascii=False, separators=(",", ":")), encoding="utf-8"
    )
    header = ["# واژه‌نامهٔ انگلیسی–فارسی روش پژوهش", "",
              "هر مدخل یک‌بار آمده است. برابرهای دیگرِ به‌کاررفته در درس‌ها کنار برابر اصلی آمده‌اند.",
              "", "| English | برابر فارسی | توضیح | درس نمونه |", "| --- | --- | --- | --- |"]
    for row in glossary:
        linked = [f"[درس]({p})" for p in row["lessons"][:1]]
        cells = [row["en"], "، ".join(x for x in [row["fa"], *row["aliases"]] if x),
                 row["description"], " ".join(linked)]
        header.append("| " + " | ".join(cell.replace("|", r"\|") for cell in cells) + " |")
    (ROOT / "GLOSSARY_EN_FA.md").write_text("\n".join(header) + "\n", encoding="utf-8")
    missing = [row["en"] for row in glossary if not row["description"] or not row["fa"]]
    print(f"{len(modules)} modules, {len(lessons)} lessons, "
          f"{sum(len(r['exercises']) for r in lessons)} exercises, {len(glossary)} glossary entries")
    if missing:
        raise ValueError("Needs gloss: " + ", ".join(missing))


if __name__ == "__main__":
    main()
