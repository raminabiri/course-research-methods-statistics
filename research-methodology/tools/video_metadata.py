"""Read public YouTube metadata only. Run from the course root."""
import concurrent.futures
import json
from pathlib import Path
import re
import urllib.parse
import urllib.request

def lookup(key):
    params = urllib.parse.urlencode(dict(url='https://www.youtube.com/watch?v='+key,format='json'))
    try:
        with urllib.request.urlopen('https://www.youtube.com/oembed?'+params,timeout=10) as response:
            result = json.load(response)
        return key, dict(title=result['title'],channel=result['author_name'])
    except (OSError,ValueError,KeyError) as error:
        return key, dict(error=str(error))

if __name__ == '__main__':
    ids=set(re.findall(r'youtube\.com/watch\?v=([\w-]{11})',Path('reports/videos.md').read_text()))
    if not ids:
        raise SystemExit('Missing video list')
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        results=dict(pool.map(lookup,sorted(ids)))
    print(json.dumps(results,ensure_ascii=False,indent=2))
