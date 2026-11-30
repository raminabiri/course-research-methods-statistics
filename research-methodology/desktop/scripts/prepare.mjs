import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const python = process.env.COURSE_PYTHON || (process.platform === 'win32' ? 'python' : 'python3');
const builder = fileURLToPath(new URL('./build_course.py', import.meta.url));
const result = spawnSync(python, [builder], { stdio: 'inherit' });
if (result.error) console.error(result.error.message);
process.exit(result.status ?? 1);
