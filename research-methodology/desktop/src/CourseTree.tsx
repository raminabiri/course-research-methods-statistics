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

type BranchOptions = {
  onSelect?: () => void;
  role?: 'module' | 'lesson';
  active?: boolean;
  current?: boolean;
  complete?: boolean;
};

function Branch({ label, open, onToggle, options, children }: {
  label: string; open: boolean; onToggle: () => void; options?: BranchOptions; children: ReactNode;
}) {
  const arrow = <span className="tree-chevron" aria-hidden="true">‹</span>;
  return <li className="tree-branch">
    {options?.onSelect
      ? <div className="tree-row" data-current-branch={options.active ? options.role : undefined}>
          <button type="button" className="tree-label" onClick={options.onSelect}
            aria-current={options.current ? 'page' : undefined}>
            <span>{label}</span>
            {options.complete && <span className="tree-check" aria-label="خوانده شده">✓</span>}
          </button>
          <button type="button" className="tree-disclosure" aria-expanded={open} onClick={onToggle}
            aria-label={(open ? 'بستن شاخهٔ ' : 'باز کردن شاخهٔ ') + label}>{arrow}</button>
        </div>
      : <button type="button" className={'tree-toggle' + (options?.active ? ' tree-ancestor' : '')}
          aria-expanded={open} onClick={onToggle}>{arrow}<span>{label}</span></button>}
    {open && <ul className="tree-children">{children}</ul>}
  </li>;
}

export default function CourseTree(props: Props) {
  const [shown, setShown] = useState(() => !window.matchMedia('(max-width: 650px)').matches);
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
    if (!shown) return;
    const panel = container.current?.querySelector('.tree-scroll');
    const moduleRow = panel?.querySelector('[data-current-branch="module"]');
    const lessonRow = panel?.querySelector('[data-current-branch="lesson"]');
    const first = moduleRow ?? lessonRow;
    if (!panel || !first) return;
    const bounds = panel.getBoundingClientRect();
    const start = first.getBoundingClientRect().top;
    const end = (lessonRow ?? first).getBoundingClientRect().bottom;
    const focus = end - start <= bounds.height - 16 ? start : (lessonRow ?? first).getBoundingClientRect().top;
    if (focus < bounds.top || end > bounds.bottom) panel.scrollTop += focus - bounds.top - 8;
  }, [activeModule, lesson, expanded, shown]);

  function select(key: string, pick: () => void) {
    setExpanded(previous => previous.includes(key) ? previous : [...previous, key]);
    pick();
    if (window.matchMedia('(max-width: 650px)').matches) setShown(false);
  }

  const branch = (key: string, label: string, children: ReactNode, options?: BranchOptions) =>
    <Branch key={key} label={label} options={options} open={expanded.includes(key)}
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
      </>, { active: props.activePath === path })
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
    </>, {
      role: 'lesson', active: lesson?.id === row.id, current: props.activePath === row.path,
      complete: read.has(row.id), onSelect: () => select(row.id, () => props.openPage(row.path)),
    });
  }

  return <nav ref={container} className="course-tree" aria-label="فهرست کامل دوره">
    <button className="course-tree-title" aria-expanded={shown} onClick={() => setShown(previous => !previous)}>
      <span className="tree-chevron" aria-hidden="true">‹</span><strong>درس‌ها و ماژول‌ها</strong>
    </button>
    {shown && <div className="tree-scroll"><ul className="tree-root">
      {course.modules.map(mod => branch(mod.id, exerciseNumber.format(Number(mod.id.slice(1))) + ' · ' + mod.title, <>
        {mod.lessons.map(id => entriesFor(byId.get(id)!))}
        {assetsFor(mod)}
      </>, {
        role: 'module', active: mod.id === activeModule, current: props.activePath === mod.path,
        onSelect: () => select(mod.id, () => props.openPage(mod.path)),
      }))}
      {branch('shared', 'منابع و پیوندهای دوره', ['curriculum/README.md', 'references/README.md', 'glossary.md', 'STYLE_GUIDE.md']
        .map(resourcePage), { active: ['curriculum/README.md', 'references/README.md', 'glossary.md', 'STYLE_GUIDE.md'].includes(props.activePath) })}
    </ul></div>}
  </nav>;
}
