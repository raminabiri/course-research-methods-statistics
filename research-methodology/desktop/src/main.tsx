import { useEffect, useMemo, useRef, useState } from 'react';
import { createRoot } from 'react-dom/client';
import Markdown from 'react-markdown';
import remarkGfm from 'remark-gfm';
import remarkMath from 'remark-math';
import rehypeRaw from 'rehype-raw';
import rehypeSanitize, { defaultSchema } from 'rehype-sanitize';
import rehypeKatex from 'rehype-katex';
import rehypeSlug from 'rehype-slug';
import { isTauri } from '@tauri-apps/api/core';
import { openUrl } from '@tauri-apps/plugin-opener';
import { save } from '@tauri-apps/plugin-dialog';
import { writeFile } from '@tauri-apps/plugin-fs';
import course from './course.generated.json';
import CourseTree, { courseKey, type CoursePosition, type ReadingHeading } from './CourseTree';
import 'katex/dist/katex.min.css';
import './style.css';

type View = 'home' | 'lessons' | 'practice' | 'glossary' | 'project' | 'notes';
type Level = 'all' | 'مقدماتی' | 'متوسط' | 'پیشرفته';
type Lesson = typeof course.lessons[number];
type Saved = {
  last: string; read: string[]; answers: Record<string, string>; reviewed: string[];
  bookmarks: string[]; notes: Record<string, string>; project: Record<string, string>;
  checkpoints: string[]; dark: boolean; seen?: string[];
};

const pages: Record<string, string> = course.pages;
const nav: Record<string, { previous: string; next: string; home: string }> = course.navigation;
const byId = new Map(course.lessons.map(lesson => [lesson.id, lesson]));
const byPath = new Map(course.lessons.map(lesson => [lesson.path, lesson]));
const assets = new Set(course.assets);
const storageKey = 'research-methodology:profile:1';
const empty: Saved = { last: '', read: [], answers: {}, reviewed: [], bookmarks: [],
  notes: {}, project: {}, checkpoints: [], dark: false, seen: [] };
const number = new Intl.NumberFormat('fa-IR');
const levelNames: Level[] = ['all', 'مقدماتی', 'متوسط', 'پیشرفته'];
const routes: { id: View; label: string; icon: string }[] = [
  { id: 'practice', label: 'تمرین و پاسخ', icon: 'practice' },
  { id: 'glossary', label: 'واژه‌نامهٔ دوزبانه', icon: 'glossary' },
  { id: 'project', label: 'پروژهٔ پایانی', icon: 'project' },
  { id: 'notes', label: 'نشان‌ها و یادداشت‌ها', icon: 'notes' },
];
const projectFields = [
  ['question', 'پرسش و برآورد هدف'], ['protocol', 'طرح و پروتکل'],
  ['analysis', 'برنامهٔ تحلیل و داده'], ['feedback', 'بازخورد همتا و پاسخ'],
  ['delivery', 'نسخهٔ تحویل و نتیجهٔ آزمون'],
];
const profile = (): Saved => {
  try {
    const value = JSON.parse(localStorage.getItem(storageKey) ?? 'null');
    return validProfile(value) ? value : empty;
  } catch {
    return empty;
  }
};
const stringMap = (value: unknown): value is Record<string, string> =>
  !!value && typeof value === 'object' && !Array.isArray(value) &&
  Object.values(value).every(item => typeof item === 'string');
const strings = (value: unknown): value is string[] =>
  Array.isArray(value) && value.every(item => typeof item === 'string');

function validProfile(value: unknown): value is Saved {
  if (!value || typeof value !== 'object') return false;
  const x = value as Record<string, unknown>;
  return typeof x.last === 'string' && typeof x.dark === 'boolean' &&
    (x.seen === undefined || strings(x.seen)) &&
    [x.read, x.reviewed, x.bookmarks, x.checkpoints].every(strings) &&
    [x.answers, x.notes, x.project].every(stringMap);
}
const fa = (n: number) => number.format(n);
const normalize = (value: string) => value.toLowerCase().normalize('NFKC')
  .replace(/[يى]/g, 'ی').replace(/ك/g, 'ک').replace(/[\u064b-\u065f]/g, '')
  .replace(/[\u200c\s]+/g, '');
const includes = (haystack: string, needle: string) => normalize(haystack).includes(normalize(needle));
const toggle = (values: string[], key: string) =>
  values.includes(key) ? values.filter(value => value !== key) : [...values, key];

function Icon({ name, size = 20 }: { name: string; size?: number }) {
  const paths: Record<string, string> = {
    home: 'M3 11 12 3l9 8v9H3z M9 20v-6h6v6',
    book: 'M12 5v15 M3 4c4-1 7 0 9 2 2-2 5-3 9-2v14c-4-1-7 0-9 2-2-2-5-3-9-2z',
    practice: 'M5 3h14v18H5z M8 9l2 2 4-4 M8 15h8 M8 18h5',
    glossary: 'M4 4h16v16H4z M8 8h8 M8 12h8 M8 16h5',
    project: 'M3 7h8l2 2h8v11H3z M3 7V4h8l2 3',
    notes: 'M6 4h12v17l-6-4-6 4z',
    search: 'M16 16l5 5 M10.5 4a6.5 6.5 0 1 0 0 13 6.5 6.5 0 0 0 0-13',
    arrow: 'M19 12H5m6-6-6 6 6 6',
    moon: 'M20 15a8 8 0 0 1-11-11 8 8 0 1 0 11 11z',
    sun: 'M12 2v3m0 14v3m10-10h-3M5 12H2m17-7-2 2M7 17l-2 2m14 0-2-2M7 7 5 5m7 3a4 4 0 1 0 0 8 4 4 0 0 0 0-8z',
  };
  return <svg aria-hidden="true" width={size} height={size} viewBox="0 0 24 24"
    fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round">
    <path d={paths[name]} />
  </svg>;
}

const sanitize = {
  ...defaultSchema,
  tagNames: [...(defaultSchema.tagNames ?? []), 'details', 'summary', 'bdi', 'figure', 'figcaption'],
  attributes: { ...defaultSchema.attributes, '*': [...(defaultSchema.attributes?.['*'] ?? []), 'dir', 'lang'] },
};
const imageBase = import.meta.env.BASE_URL;
function resolve(name: string, href: string) {
  const url = new URL(href, 'https://course.invalid/' + name);
  if (url.origin !== 'https://course.invalid') return null;
  return { path: decodeURIComponent(url.pathname.slice(1)), fragment: url.hash };
}
const assetUrl = (path: string) => imageBase + 'course/' + path.split('/').map(encodeURIComponent).join('/');
async function saveDownload(name: string, blob: Blob) {
  if (isTauri()) {
    try {
      const destination = await save({ defaultPath: name, title: 'ذخیرهٔ فایل' });
      if (destination) await writeFile(destination, new Uint8Array(await blob.arrayBuffer()));
    } catch { window.alert('فایل ذخیره نشد. مسیر و اجازهٔ نوشتن را بررسی کنید.'); }
    return;
  }
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url; a.download = name; a.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}
const download = (name: string, content: string, type: string) =>
  void saveDownload(name, new Blob([content], { type }));
function external(url: string) {
  if (isTauri()) void openUrl(url).catch(() => window.open(url, '_blank', 'noopener,noreferrer'));
  else window.open(url, '_blank', 'noopener,noreferrer');
}
function courseMath(text: string) {
  return text.split(/(```[\s\S]*?```|`[^`\n]*`)/g).map((piece, index) =>
    index % 2 ? piece : piece
      .replace(/\\\[([\s\S]*?)\\\]/g, (_match, body: string) => '\n\n$$\n' + body + '\n$$\n\n')
      .replace(/\\\(([^\n]*?)\\\)/g, (_match, body: string) => '$' + body + '$')).join('');
}
function lessonBody(text: string, level: Level, lesson: boolean) {
  let markdown = text.split('<!-- COURSE_NAV_START -->')[0]
    .replace(/<div\b[^>]*>|<\/div>/gi, '').trim();
  if (!lesson) return markdown;
  markdown = markdown.replace(/^# [^\n]*\n+/, '');
  if (level === 'all') return markdown;
  return markdown.split(/(?=^## )/m).filter(piece => {
    const match = piece.match(/^## سطح\s+(مقدماتی|متوسط|پیشرفته)/);
    return !match || match[1] === level;
  }).join('');
}

function Text({ text, path, onNavigate, onExternal = external }: {
  text: string; path: string; onNavigate: (path: string, fragment?: string) => void;
  onExternal?: (url: string) => void;
}) {
  return <div className="reading">
    <Markdown remarkPlugins={[remarkGfm, remarkMath]}
      rehypePlugins={[rehypeRaw, [rehypeSanitize, sanitize], rehypeSlug, rehypeKatex]}
      components={{
        a({ href, children }) {
          if (!href) return <span>{children}</span>;
          try {
            const local = resolve(path, href);
            if (local && pages[local.path]) return <a href={href}
              onClick={event => { event.preventDefault(); onNavigate(local.path, local.fragment); }}>{children}</a>;
            if (local && assets.has(local.path)) return <a href={assetUrl(local.path)} download onClick={event => {
              if (!isTauri()) return;
              event.preventDefault();
              void fetch(assetUrl(local.path)).then(response => {
                if (!response.ok) throw new Error();
                return response.blob();
              }).then(blob => saveDownload(local.path.split('/').pop()!, blob))
                .catch(() => window.alert('فایل همراه باز نشد.'));
            }}>{children}</a>;
            if (local) return <a href={'https://github.com/raminabiri/course-research-methods-statistics/blob/main/research-methodology/' +
              local.path.split('/').map(encodeURIComponent).join('/') + local.fragment}
              onClick={event => { event.preventDefault(); onExternal(event.currentTarget.href); }}>{children}</a>;
            if (/^https?:\/\//i.test(href)) return <a href={href} onClick={event => {
              event.preventDefault(); onExternal(href);
            }}>{children}</a>;
          } catch { /* A malformed link remains plain text. */ }
          return <span>{children}</span>;
        },
        img({ src, alt }) {
          if (typeof src !== 'string') return null;
          try {
            const local = resolve(path, src);
            if (local && assets.has(local.path)) return <img src={assetUrl(local.path)} alt={alt ?? ''} loading="lazy" />;
          } catch { /* Keep captions readable even when an image is absent. */ }
          return <span>{alt}</span>;
        },
      }}>{courseMath(text)}</Markdown>
  </div>;
}

function App() {
  const [saved, setSaved] = useState(profile);
  const [view, setView] = useState<View>('home');
  const [path, setPath] = useState('');
  const [module, setModule] = useState('M01');
  const [level, setLevel] = useState<Level>('all');
  const [practice, setPractice] = useState('');
  const [revealed, setRevealed] = useState<string[]>([]);
  const [search, setSearch] = useState('');
  const [gloss, setGloss] = useState('');
  const [notice, setNotice] = useState('');
  const [saveFailed, setSaveFailed] = useState(false);
  const [position, setPosition] = useState<CoursePosition | null>(null);
  const [headings, setHeadings] = useState<ReadingHeading[]>([]);
  const [jump, setJump] = useState<{ key: string } | null>(null);
  const lessonContent = useRef<HTMLElement>(null);
  const practiceContent = useRef<HTMLElement>(null);
  const searchInput = useRef<HTMLInputElement>(null);
  const fragmentRef = useRef('');
  const active = byPath.get(path);
  const last = pages[saved.last] ? saved.last : course.lessons[0].path;
  const moduleRows = course.modules.find(row => row.id === module) ?? course.modules[0];
  const practiceLesson = byId.get(practice) ?? course.lessons.find(row => row.exercises.length)!;
  const exerciseCount = course.lessons.reduce((sum, row) => sum + row.exercises.length, 0);
  useEffect(() => {
    try { localStorage.setItem(storageKey, JSON.stringify(saved)); setSaveFailed(false); }
    catch { setSaveFailed(true); }
  }, [saved]);
  useEffect(() => { document.documentElement.dataset.theme = saved.dark ? 'dark' : 'light'; }, [saved.dark]);
  useEffect(() => {
    const handler = (event: KeyboardEvent) => {
      if (event.key === '/' && !(event.target instanceof HTMLElement &&
        (event.target.matches('input, textarea, select') || event.target.isContentEditable))) {
        event.preventDefault(); searchInput.current?.focus();
      }
      if (event.key === 'Escape') setSearch('');
    };
    window.addEventListener('keydown', handler);
    return () => window.removeEventListener('keydown', handler);
  }, []);
  useEffect(() => {
    if (!fragmentRef.current) return;
    const key = decodeURIComponent(fragmentRef.current.slice(1));
    fragmentRef.current = '';
    requestAnimationFrame(() => document.getElementById(key)?.scrollIntoView());
  }, [path, view]);

  function go(next: View) {
    setView(next); setSearch('');
    if (next === 'lessons') setPath('');
    window.scrollTo(0, 0);
  }
  function open(path: string, fragment = '') {
    const lesson = byPath.get(path);
    if (lesson) {
      setModule(lesson.module); setLevel('all');
      setSaved(previous => ({ ...previous, last: path }));
    }
    const samePage = path === active?.path;
    if (fragment && samePage) {
      document.getElementById(decodeURIComponent(fragment.slice(1)))?.scrollIntoView();
    } else {
      fragmentRef.current = fragment;
      window.scrollTo(0, 0);
    }
    setView('lessons'); setPath(path); setSearch('');
  }
  function remember(key: string) {
    setSaved(previous => (previous.seen ?? []).includes(key) ? previous
      : { ...previous, seen: [...(previous.seen ?? []), key] });
  }

  function openResourceLink(url: string) {
    remember(courseKey.link(url));
    external(url);
  }

  async function downloadResource(path: string) {
    try {
      const response = await fetch(assetUrl(path));
      if (!response.ok) throw new Error();
      await saveDownload(path.split('/').pop()!, await response.blob());
      remember('file:' + path);
    } catch { window.alert('فایل همراه باز نشد.'); }
  }

  function openPractice(lesson: Lesson, id: string, mode: 'exercise' | 'answer') {
    setPractice(lesson.id);
    if (mode === 'answer') setRevealed(previous => previous.includes(id) ? previous : [...previous, id]);
    setJump({ key: courseKey[mode](id) });
    go('practice');
  }

  function goToHeading(id: string) {
    setJump({ key: id });
  }

  useEffect(() => {
    if (!jump) return;
    requestAnimationFrame(() => document.getElementById(jump.key)?.scrollIntoView({
      block: 'start',
    }));
  }, [jump]);

  useEffect(() => {
    const current = view === 'lessons' && path ? lessonContent.current : view === 'practice' ? practiceContent.current : null;
    if (!current) { setPosition(null); setHeadings([]); return; }
    const lessonHeadings = view === 'lessons' && active
      ? Array.from(current.querySelectorAll<HTMLElement>('.reading h2[id], .reading h3[id]'))
      : [];
    setHeadings(lessonHeadings.map(node => ({ id: node.id, title: node.textContent?.trim() ?? node.id })));
    const anchors = view === 'practice'
      ? Array.from(current.querySelectorAll<HTMLElement>('[data-study-position]')).map(node => ({
          node, key: node.id, kind: node.dataset.studyPosition as 'exercise' | 'answer',
        }))
      : lessonHeadings.map(node => ({ node, key: courseKey.section(path, node.id), kind: 'section' as const }));
    let frame = 0;
    const measure = () => {
      frame = 0;
      const marker = (document.querySelector('.topbar')?.getBoundingClientRect().bottom ?? 70) +
        (window.innerWidth <= 650 ? 68 : 56);
      let selected: CoursePosition | null = view === 'lessons'
        ? { key: courseKey.page(path), kind: 'page' }
        : anchors[0] ? { key: anchors[0].key, kind: anchors[0].kind } : null;
      for (const anchor of anchors) {
        if (anchor.node.getBoundingClientRect().top <= marker) {
          selected = { key: anchor.key, kind: anchor.kind };
        } else break;
      }
      setPosition(previous => previous?.key === selected?.key ? previous : selected);
    };
    const schedule = () => { if (!frame) frame = requestAnimationFrame(measure); };
    schedule();
    window.addEventListener('scroll', schedule, { passive: true });
    window.addEventListener('resize', schedule);
    return () => {
      cancelAnimationFrame(frame);
      window.removeEventListener('scroll', schedule);
      window.removeEventListener('resize', schedule);
    };
  }, [active, path, view, level, practiceLesson, revealed]);

  useEffect(() => {
    const key = position?.key;
    if (!key) return;
    const timer = window.setTimeout(() => {
      setSaved(previous => (previous.seen ?? []).includes(key) ? previous
        : { ...previous, seen: [...(previous.seen ?? []), key] });
    }, 1600);
    return () => window.clearTimeout(timer);
  }, [position]);

  const hits = useMemo(() => search.trim().length < 2 ? [] : course.lessons.filter(row =>
    includes(row.title, search) || includes(row.module_title, search) ||
    includes(pages[row.path], search)).slice(0, 8), [search]);
  const glossary = useMemo(() => course.glossary.filter(row =>
    !gloss.trim() || includes([row.fa, row.en, row.description, ...row.aliases].join(' '), gloss)), [gloss]);
  const readCount = course.lessons.filter(row => saved.read.includes(row.id)).length;
  const reviewedCount = course.lessons.reduce((n, row) =>
    n + row.exercises.filter(ex => saved.reviewed.includes(ex.id)).length, 0);
  const changeNotes = (path: string, value: string) =>
    setSaved(previous => ({ ...previous, notes: { ...previous.notes, [path]: value } }));

  return <>
    <header className="topbar">
      <button className="brand" onClick={() => go('home')}>
        <img src={imageBase + 'icon.png'} alt="" />
        <span>روش پژوهش<small>علوم پزشکی و زیستی</small></span>
      </button>
      <div className="global-search">
        <Icon name="search" size={18} />
        <input ref={searchInput} value={search} onChange={event => setSearch(event.target.value)}
          placeholder="جست‌وجو در درس‌ها" aria-label="جست‌وجو در درس‌ها" />
        <kbd>/</kbd>
        {search.trim().length >= 2 && <div className="search-results">
          {hits.length === 0 ? <p>درسی پیدا نشد.</p> : hits.map(row =>
            <button key={row.id} onClick={() => open(row.path)}>{row.title}<small>{row.module_title}</small></button>)}
        </div>}
      </div>
      <button className="icon-button" aria-label={saved.dark ? 'پوستهٔ روشن' : 'پوستهٔ تیره'}
        onClick={() => setSaved(previous => ({ ...previous, dark: !previous.dark }))}>
        <Icon name={saved.dark ? 'sun' : 'moon'} />
      </button>
    </header>
    <div className="layout">
      <aside className="sidebar" aria-label="فهرست اصلی">
        <button className={view === 'home' ? 'selected' : ''}
          aria-current={view === 'home' ? 'page' : undefined} onClick={() => go('home')}>
          <Icon name="home" /><span>پیشخوان</span>
        </button>
        <CourseTree activePath={view === 'lessons' ? path : ''}
          practiceLesson={view === 'practice' ? practiceLesson : undefined}
          position={position} headings={headings} seen={saved.seen ?? []}
          read={saved.read} reviewed={saved.reviewed}
          openPage={open} jumpToHeading={goToHeading}
          openPractice={openPractice} openLink={openResourceLink}
          downloadFile={path => void downloadResource(path)} />
        {routes.map(route => <button key={route.id} className={view === route.id ? 'selected' : ''}
          aria-current={view === route.id ? 'page' : undefined} onClick={() => go(route.id)}>
          <Icon name={route.icon} /><span>{route.label}</span>
        </button>)}
        <div className="sidebar-footer">
          <button onClick={() => open('STYLE_GUIDE.md')}><Icon name="book" size={17} />شیوه‌نامهٔ نویسنده</button>
          <span>نسخهٔ آفلاین درس‌نامه</span>
        </div>
      </aside>
      <main>
        {saveFailed && <p className="notice" role="alert">نوشتن در حافظهٔ دستگاه ممکن نشد. از پیشرفت و یادداشت‌ها پشتیبان بگیرید.</p>}
        {view === 'home' && <>
          <section className="hero">
            <div className="hero-copy"><p className="eyebrow">درس‌نامهٔ تعاملی</p>
              <h1>روش پژوهش</h1>
              <p>از پرسش پژوهش تا طراحی مطالعه، تحلیل و تحویل پروژهٔ پایانی</p>
              <div className="actions">
                <button className="primary" onClick={() => open(last)}>{saved.last ? 'ادامهٔ مطالعه' : 'آغاز مطالعه'} <Icon name="arrow" size={17} /></button>
                <button className="secondary" onClick={() => go('project')}>پروژهٔ پایانی</button>
              </div>
            </div>
            <div className="hero-art" aria-hidden="true"><img src={imageBase + 'icon.png'} alt="" /></div>
          </section>
          <section className="stats" aria-label="پیشرفت">
            <div className="card stat"><span>درس‌های خوانده‌شده</span><strong>{fa(readCount)}<small> از {fa(course.lessons.length)}</small></strong><progress value={readCount} max={course.lessons.length} /></div>
            <div className="card stat"><span>تمرین‌های مرورشده</span><strong>{fa(reviewedCount)}<small> از {fa(exerciseCount)}</small></strong><progress value={reviewedCount} max={exerciseCount} /></div>
            <div className="card stat"><span>ماژول‌های دوره</span><strong>{fa(course.modules.length)}</strong><small>{fa(course.glossary.length)} مدخل واژه‌نامه</small></div>
          </section>
          {saved.last && <section className="card resume"><div><small>آخرین درس</small><strong>{byPath.get(last)?.title}</strong></div>
            <button className="outline" onClick={() => open(last)}>ادامه <Icon name="arrow" size={16} /></button></section>}
        </>}
        {(view === 'home' || view === 'lessons' && !path) && <section className="modules">
          <div className="section-heading"><h2>ماژول‌های دوره</h2></div>
          <div className="module-grid">{course.modules.map(row => {
            const count = row.lessons.filter(id => saved.read.includes(id)).length;
            return <button className="card module-card" key={row.id} onClick={() => open(row.path)}>
              <span className="module-index">{fa(Number(row.id.slice(1)))}</span><strong>{row.title}</strong>
              <small>{fa(count)} از {fa(row.lessons.length)} درس خوانده شده</small>
            </button>;
          })}</div>
        </section>}
        {view === 'lessons' && path && <article className="card lesson" ref={lessonContent}>
          <div className="breadcrumbs"><button onClick={() => go('lessons')}>درس‌ها</button>
            {active && <button onClick={() => open(moduleRows.path)}>{moduleRows.title}</button>}</div>
          {active && <>
            <h1>{active.title}</h1>
            <div className="lesson-tools">
              <div className="segmented" aria-label="سطح درس">{levelNames.map(name =>
                <button key={name} aria-pressed={level === name} onClick={() => setLevel(name)}>
                  {name === 'all' ? 'همهٔ سطح‌ها' : name}
                </button>)}</div>
              <button className="outline" aria-pressed={saved.bookmarks.includes(path)}
                onClick={() => setSaved(previous => ({ ...previous, bookmarks: toggle(previous.bookmarks, path) }))}>
                <Icon name="notes" size={16} />{saved.bookmarks.includes(path) ? 'نشان‌گذاری شده' : 'نشان‌گذاری'}
              </button>
            </div>
          </>}
          <Text text={lessonBody(pages[path] ?? '', level, !!active)} path={path} onNavigate={open} onExternal={openResourceLink} />
          {active && <div className="lesson-end">
            <label>یادداشت درس<textarea value={saved.notes[path] ?? ''} onChange={event => changeNotes(path, event.target.value)} /></label>
            <div className="actions"><button className="primary" aria-pressed={saved.read.includes(active.id)}
              onClick={() => setSaved(previous => ({ ...previous, read: toggle(previous.read, active.id) }))}>
              {saved.read.includes(active.id) ? 'خوانده شد ✓' : 'ثبت مطالعه'}
            </button><button className="outline" onClick={() => { setPractice(active.id); go('practice'); }}>تمرین‌های درس</button></div>
          </div>}
          {nav[path] && <nav className="page-nav" aria-label="مسیر خواندن">
            {pages[nav[path].previous] && <button className="outline" onClick={() => open(nav[path].previous)}>صفحهٔ پیشین</button>}
            {pages[nav[path].next] && <button className="outline" onClick={() => open(nav[path].next)}>صفحهٔ پسین <Icon name="arrow" size={16} /></button>}
          </nav>}
        </article>}
        {view === 'practice' && <section className="section-content" ref={practiceContent}>
          <h1>تمرین و پاسخ</h1>
          <label className="picker">درس<select value={practiceLesson.id} onChange={event => setPractice(event.target.value)}>
            {course.modules.map(row => <optgroup key={row.id} label={row.title}>{row.lessons.map(id => {
              const item = byId.get(id)!;
              return <option key={id} value={id} disabled={!item.exercises.length}>{item.title}</option>;
            })}</optgroup>)}</select></label>
          {practiceLesson.exercises.map(ex => <article key={ex.id} className="card exercise" id={courseKey.exercise(ex.id)} data-study-position="exercise">
            <div className="section-heading"><h2>{ex.id.includes('-B') ? 'مقدماتی' : ex.id.includes('-I') ? 'متوسط' : 'پیشرفته'}</h2><code dir="ltr">{ex.id}</code></div>
            <Text text={ex.question} path={practiceLesson.exercises_path ?? practiceLesson.path} onNavigate={open} onExternal={openResourceLink} />
            <label>پاسخ من<textarea value={saved.answers[ex.id] ?? ''} onChange={event =>
              setSaved(previous => ({ ...previous, answers: { ...previous.answers, [ex.id]: event.target.value } }))} /></label>
            <div className="actions"><button className="outline" aria-expanded={revealed.includes(ex.id)}
              onClick={() => {
                if (!revealed.includes(ex.id)) setJump({ key: courseKey.answer(ex.id) });
                setRevealed(previous => toggle(previous, ex.id));
              }}>
              {revealed.includes(ex.id) ? 'بستن پاسخ تشریحی' : 'دیدن پاسخ تشریحی'}
            </button><button className="outline" aria-pressed={saved.reviewed.includes(ex.id)}
              onClick={() => setSaved(previous => ({ ...previous, reviewed: toggle(previous.reviewed, ex.id) }))}>
              {saved.reviewed.includes(ex.id) ? 'مرور شد ✓' : 'ثبت مرور'}
            </button></div>
            {revealed.includes(ex.id) && <div className="answer" id={courseKey.answer(ex.id)} data-study-position="answer"><Text text={ex.answer}
              path={practiceLesson.solutions_path ?? practiceLesson.path} onNavigate={open} onExternal={openResourceLink} /></div>}
          </article>)}
        </section>}
        {view === 'glossary' && <section className="section-content">
          <h1>واژه‌نامهٔ انگلیسی–فارسی</h1>
          <label className="picker">جست‌وجوی واژه یا توضیح<input value={gloss} onChange={event => setGloss(event.target.value)} /></label>
          <p className="muted">{fa(glossary.length)} مدخل</p>
          <div className="gloss-grid">{glossary.map(entry => <article key={entry.en} className="card glossary-entry">
            <h2>{entry.fa}</h2><span className="latin" dir="ltr" lang="en">{entry.en}</span>
            {entry.aliases.length > 0 && <small>برابرهای دیگر: {entry.aliases.join('، ')}</small>}
            <p>{entry.description}</p>
            {entry.lessons[0] && <button className="text-button" onClick={() => open(entry.lessons[0])}>درس مرتبط <Icon name="arrow" size={15} /></button>}
          </article>)}</div>
        </section>}
        {view === 'project' && <section className="section-content">
          <h1>پروژهٔ پایانی</h1>
          <div className="actions project-links">
            <button className="outline" onClick={() => open('16_capstone_project/README.md')}>مسیر فاز ۱۶</button>
            <button className="outline" onClick={() => open('16_capstone_project/workshop/README.md')}>کارگاه دادهٔ ساختگی</button>
            <button className="primary" onClick={() => download('capstone.md', '# پروژهٔ پایانی\n\n' +
              projectFields.map(([key, label]) => '## ' + label + '\n\n' + (saved.project[key] ?? '')).join('\n\n'),
              'text/markdown;charset=utf-8')}>دریافت پیش‌نویس</button>
          </div>
          <div className="card project"><h2>پروندهٔ من</h2>{projectFields.map(([key, label]) =>
            <div className="project-field" key={key}><label>{label}<textarea value={saved.project[key] ?? ''}
              onChange={event => setSaved(previous => ({ ...previous, project: { ...previous.project, [key]: event.target.value } }))} /></label>
              <label className="check"><input type="checkbox" checked={saved.checkpoints.includes(key)} onChange={() =>
                setSaved(previous => ({ ...previous, checkpoints: toggle(previous.checkpoints, key) }))} /> آمادهٔ تحویل</label></div>)}</div>
        </section>}
        {view === 'notes' && <section className="section-content">
          <h1>نشان‌ها و یادداشت‌ها</h1>
          <div className="actions"><button className="primary" onClick={() =>
            download('research-methodology-progress.json', JSON.stringify(saved, null, 2), 'application/json')}>دریافت پشتیبان</button>
            <label className="outline file-button">بازیابی پشتیبان<input type="file" accept=".json,application/json"
              onChange={async event => {
                const input = event.currentTarget; const file = input.files?.[0]; input.value = '';
                if (!file) return;
                try {
                  const value: unknown = JSON.parse(await file.text());
                  if (!validProfile(value)) throw new Error();
                  if (window.confirm('پیشرفت و نوشته‌های فعلی با این پشتیبان جایگزین شوند؟')) {
                    setSaved(value); setNotice('پشتیبان بازیابی شد.');
                  }
                } catch { setNotice('فایل پشتیبان قابل خواندن نیست.'); }
              }} /></label></div>
          {notice && <p role="status">{notice}</p>}
          <div className="card notes">{[...new Set([...saved.bookmarks, ...Object.keys(saved.notes).filter(key => saved.notes[key])])]
            .filter(key => !!pages[key]).map(key => <article key={key}>
              <button className="text-button" onClick={() => open(key)}>{byPath.get(key)?.title ?? key}</button>
              <p>{saved.notes[key]}</p>
            </article>)}
            {!saved.bookmarks.length && !Object.values(saved.notes).some(Boolean) && <p>هنوز درسی نشان‌گذاری نشده و یادداشتی ثبت نشده است.</p>}
          </div>
        </section>}
      </main>
    </div>
  </>;
}

createRoot(document.getElementById('root')!).render(<App />);
