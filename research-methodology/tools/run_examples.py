"""Re-run the published R examples in an isolated course copy."""
from pathlib import Path
import tempfile,subprocess,shutil
base=Path(__file__).resolve().parents[1]
log=base/'RUNS'
log.mkdir(exist_ok=True)
failed=[]
with tempfile.TemporaryDirectory() as tmp:
    root=Path(tmp)
    for folder in [base/'data',*base.glob('[01][0-9]_*')]:
        if folder.is_dir():
            shutil.copytree(folder,root/folder.name)
    for script in sorted(root.glob('**/*.R')):
        rel=script.relative_to(root)
        cwd=root
        if script.name in ('practice.R','calendar.R'):
            cwd=script.parents[1]
        elif script.parent.name=='workshop':
            cwd=script.parent
        cmd=['Rscript','--vanilla',str(script.relative_to(cwd))]
        result=subprocess.run(cmd,cwd=cwd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        output=log/rel.with_suffix('.txt')
        output.parent.mkdir(exist_ok=True,parents=True)
        output.write_text(result.stdout.replace(tmp,'<course>'))
        print(rel,result.returncode)
        if result.returncode:
            failed.append(str(rel))
if failed:
    raise SystemExit(', '.join(failed))
