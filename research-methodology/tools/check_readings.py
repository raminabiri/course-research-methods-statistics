"""Cross-check reading and video records against the active lessons."""
from pathlib import Path
import json,re
root=Path(__file__).resolve().parents[1]
videos=set()
lessons=0
for manifest in sorted(root.glob('[01]*/manifest.json')):
    catalog=json.loads((manifest.parent/'resources/catalog.json').read_text())
    for item in json.loads(manifest.read_text())['lessons']:
        lessons+=1
        text=(root/item['path']).read_text()
        refs=[catalog['references'][key] for key in item['references'] if key.startswith('READ-')]
        assert len({ref['url'] for ref in refs})>=3,item['id']
        for ref in refs:
            assert re.search(r'فصل \d+|DOI 10\.',ref['title']) and ref['title'] in text,item['id']
        keys=set()
        for key in item['videos']:
            video=catalog['videos'][key]
            url=video['url'].split('&')[0]
            assert video['title'] in text and video['channel'] in text and url in text,(item['id'],key)
            keys.add(url)
        assert len(keys)>=2,item['id']
        videos.update(keys)
print(lessons,'lessons,',len(videos),'distinct videos')
