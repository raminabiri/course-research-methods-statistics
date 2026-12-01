import { useEffect, useMemo, useRef, useState, type ReactNode } from 'react';
import course from './course.generated.json';

type Lesson = typeof course.lessons[number];
type Kind = 'page' | 'section' | 'exercise' | 'answer' | 'resource' | 'link' | 'file';
export type CoursePosition = { key: string; kind: Kind };
export type ReadingHeading = { id: string; title: string };
export const courseKey = {
  page: (path: string) => 'page:' + path,
  section: (path: string, id: string) => 'section:' + path + '#' + id,
  exercise: (id: string) => 'exercise:' + id,
  answer: (id: string) => 'answer:' + id,
  link: (url: string) => 'link:' + url,
};

const pages: Record<string, string> = course.pages;
const byId = new Map(course.lessons.map(item => [item.id, item]));
const byRelatedPath = new Map(course.lessons.flatMap(item =>
  [item.path, item.exercises_path, item.solutions_path]
    .filter((path): path is string => !!path)
    .map(path => [path, item] as const)));
const titles = new Map(Object.entries(pages).map(([path, text]) =>
  [path, text.match(/^#\s+(.+)$/m)?.[1] ?? path.split('/').pop()!]));
const relatedFiles = (folder: string, paths: string[]) => paths.filter(path =>
  path.startsWith(folder + '/') && /\/(resources|data|code|workshop)\//.test(path));
const moduleResources = new Map(course.modules.map(mod => {
  const folder = mod.path.split('/')[0];
  return [mod.id, {
    pages: relatedFiles(folder, Object.keys(pages)),
    assets: relatedFiles(folder, course.assets).filter(path => !path.endsWith('.json')),
  }] as const;
}));
function externalLinks(path: string) {
  const matches = [...(pages[path] ?? '').matchAll(/\[([^\]\n]+)\]\((https?:\/\/[^\s)]+)\)/g)];
  return [...new Map(matches.map(match => [match[2], match[1]])).entries()];
}
const links = new Map(Object.keys(pages).map(path => [path, externalLinks(path)]));
const exerciseNumber = new Intl.NumberFormat('fa-IR');
const levelName: Record<string, string> = { B: 'مقدماتی', I: 'متوسط', A: 'پیشرفته' };

type Props = {
  activePath: string;
  practiceLesson?: Lesson;
  position: CoursePosition | null;
  headings: ReadingHeading[];
  seen: string[];
  read: string[];
  reviewed: string[];
  openPage: (path: string) => void;
  jumpToHeading: (id: string) => void;
  openPractice: (lesson: Lesson, id: string, mode: 'exercise' | 'answer') => void;
  openLink: (url: string) => void;
  downloadFile: (path: string) => void;
};

function Branch({ label, open, onToggle, active, children }: {
  label: string; open: boolean; onToggle: () => void; active?: boolean; children: ReactNode;
}) {
  return <li className="tree-branch">
    <button className={'tree-toggle' + (active ? ' tree-ancestor' : '')} aria-expanded={open} onClick={onToggle}>
      <span className="tree-chevron" aria-hidden="true">‹</span><span>{label}</span>
    </button>
    {open && <ul className="tree-children">{children}</ul>}
  </li>;
}

export default function CourseTree(props: Props) {
  const [shown, setShown] = useState(false);
  const [expanded, setExpanded] = useState<string[]>([]);
  const container = useRef<HTMLElement>(null);
  const lesson = props.practiceLesson ?? byRelatedPath.get(props.activePath);
  const activeModule = lesson?.module ?? course.modules.find(mod =>
    props.activePath.startsWith(mod.path.split('/')[0] + '/'))?.id;
  const position = props.position?.key ?? '';
  const group = props.practiceLesson
    ? props.position?.kind === 'answer' ? 'answers' : 'exercises'
    : props.activePath === lesson?.exercises_path ? 'exercises'
      : props.activePath === lesson?.solutions_path ? 'answers'
        : 'sections';
  const done = useMemo(() => new Set(props.seen), [props.seen]);
  const read = useMemo(() => new Set(props.read), [props.read]);
  const reviewed = useMemo(() => new Set(props.reviewed), [props.reviewed]);

  useEffect(() => {
    if (!activeModule) {
      if (['curriculum/README.md', 'references/README.md', 'glossary.md', 'STYLE_GUIDE.md'].includes(props.activePath)) {
        if (!window.matchMedia('(max-width: 650px)').matches) setShown(true);
        setExpanded(previous => [...new Set([...previous, 'shared', 'resource:' + props.activePath])]);
      }
      return;
    }
    if (!window.matchMedia("(max-width: 650px)").matches) setShown(true);
    const next = [activeModule, lesson?.id, props.activePath && "resource:" + props.activePath,
      lesson && lesson.id + ':' + group,
      !lesson && activeModule + ':resources'].filter((key): key is string => !!key);
    setExpanded(previous => [...new Set([...previous, ...next])]);
  }, [activeModule, lesson, group, props.activePath]);

  useEffect(() => {
    if (!shown || !position) return;
    const current = container.current?.querySelector('[aria-current="location"]');
    if (!current) return;
    const panel = container.current?.querySelector('.tree-scroll');
    if (!panel) return;
    const outer = panel.getBoundingClientRect();
    const inner = current.getBoundingClientRect();
    if (inner.top < outer.top || inner.bottom > outer.bottom) panel.scrollTop += inner.top - outer.top - 18;
  }, [position, expanded, shown]);

  const branch = (key: string, label: string, children: ReactNode, active = false) =>
    <Branch key={key} label={label} active={active} open={expanded.includes(key)}
      onToggle={() => setExpanded(current => current.includes(key)
        ? current.filter(item => item !== key) : [...current, key])}>{children}</Branch>;

  function item(key: string, label: string, pick: () => void, complete = false, latin = false) {
    const current = position === key;
    const seen = complete || done.has(key);
    return <li key={key}><button onClick={() => {
      pick();
      if (window.matchMedia('(max-width: 650px)').matches) setShown(false);
    }} className={'tree-item' + (seen ? ' tree-seen' : '')}
      aria-current={current ? 'location' : undefined}
      title={complete ? 'خوانده یا مرور شده' : seen ? 'دیده شده' : undefined}>
      <span dir={latin ? 'ltr' : undefined}>{label}</span>
      {seen && <span className="tree-check" aria-label={complete ? 'خوانده یا مرور شده' : 'دیده شده'}>{complete ? '✓' : '•'}</span>}
    </button></li>;
  }

  const resourceLink = ([url, title]: [string, string]) =>
    item(courseKey.link(url), title, () => props.openLink(url), false, /^[\u0000-ɏ]+$/.test(title));

  function resourcePage(path: string) {
    const external = links.get(path) ?? [];
    const label = titles.get(path)!;
    return external.length
      ? branch('resource:' + path, label, <>
        {item(courseKey.page(path), 'باز کردن صفحه', () => props.openPage(path))}
        {external.map(resourceLink)}
      </>, props.activePath === path)
      : item(courseKey.page(path), label, () => props.openPage(path));
  }

  function assetsFor(mod: typeof course.modules[number]) {
    const resources = moduleResources.get(mod.id)!;
    if (!resources.pages.length && !resources.assets.length) return null;
    return branch(mod.id + ':resources', 'منابع و فایل‌های ماژول', <>
      {resources.pages.map(resourcePage)}
      {resources.assets.map(path => item('file:' + path, path.split('/').pop()!, () => props.downloadFile(path), false, true))}
    </>);
  }

  function entriesFor(row: Lesson) {
    const sections = lesson?.id === row.id && props.activePath === row.path ? props.headings : [];
    const sources = links.get(row.path) ?? [];
    return branch(row.id, row.title, <>
      {item(courseKey.page(row.path), 'متن درس', () => props.openPage(row.path), read.has(row.id))}
      {sections.length > 0 && branch(row.id + ':sections', 'بخش‌های درس', sections.map(section =>
        item(courseKey.section(row.path, section.id), section.title, () => props.jumpToHeading(section.id))))}
      {row.exercises.length > 0 && (['exercise', 'answer'] as const).map(kind => {
        const isAnswer = kind === 'answer';
        const paper = isAnswer ? row.solutions_path : row.exercises_path;
        return branch(row.id + (isAnswer ? ':answers' : ':exercises'), isAnswer ? 'پاسخ‌ها' : 'تمرین‌ها', <>
          {paper && item(courseKey.page(paper), isAnswer ? 'همهٔ پاسخ‌های درس' : 'همهٔ تمرین‌های درس', () => props.openPage(paper))}
          {row.exercises.map(ex => {
            const suffix = ex.id.split('-').pop()!;
            const title = levelName[suffix[0]] + ' ' + exerciseNumber.format(Number(suffix.slice(1)));
            return item(courseKey[kind](ex.id), title, () => props.openPractice(row, ex.id, kind), reviewed.has(ex.id) && (!isAnswer || done.has(courseKey.answer(ex.id))));
          })}
        </>);
      })}
      {sources.length > 0 && branch(row.id + ':links', 'منابع و پیوندهای درس',
        sources.map(resourceLink))}
    </>, lesson?.id === row.id);
  }

  return <nav ref={container} className="course-tree" aria-label="فهرست کامل دوره">
    <button className="course-tree-title" aria-expanded={shown} onClick={() => setShown(previous => !previous)}>
      <span className="tree-chevron" aria-hidden="true">‹</span><strong>فهرست کامل دوره</strong>
    </button>
    {shown && <div className="tree-scroll"><ul className="tree-root">
      {course.modules.map(mod => branch(mod.id, exerciseNumber.format(Number(mod.id.slice(1))) + ' · ' + mod.title, <>
        {item(courseKey.page(mod.path), 'ورودی ماژول', () => props.openPage(mod.path))}
        {mod.lessons.map(id => entriesFor(byId.get(id)!))}
        {assetsFor(mod)}
      </>, mod.id === activeModule))}
      {branch('shared', 'منابع و پیوندهای دوره', ['curriculum/README.md', 'references/README.md', 'glossary.md', 'STYLE_GUIDE.md']
        .map(resourcePage), ['curriculum/README.md', 'references/README.md', 'glossary.md', 'STYLE_GUIDE.md'].includes(props.activePath))}
    </ul></div>}
  </nav>;
}
