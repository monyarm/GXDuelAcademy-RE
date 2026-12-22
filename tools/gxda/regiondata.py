"""ROM-derived text datasets (src/data/<name>.json, from the base region's ROM) in another region."""

import json
import os

from gxda import paths, rom


def load(name: str, extract, region: str) -> dict:
    """The dataset in `region`: JP beside another base region has its own gitignored
    src/data/regions/jp/<name>.json, written by extract() when missing; without a JP ROM the
    base region's texts stand in."""
    path = os.path.join(paths.DATA_DIR, f'{name}.json')
    if region == 'jp' and rom.base_region() != 'jp':
        own = os.path.join(paths.DATA_DIR, 'regions', region, f'{name}.json')
        if not os.path.exists(own) and os.path.exists(rom.rom_path(region)):
            before = os.environ.get('GXDA_REGION')
            os.environ['GXDA_REGION'] = region      # what the exporters read from
            try:
                data = extract()
            finally:
                if before is None:
                    del os.environ['GXDA_REGION']
                else:
                    os.environ['GXDA_REGION'] = before
            os.makedirs(os.path.dirname(own), exist_ok=True)
            with open(own, 'w', encoding='utf-8') as f:
                json.dump(data, f, ensure_ascii=False, indent=1)
                f.write('\n')
        if os.path.exists(own):
            path = own
    with open(path, encoding='utf-8') as f:
        return json.load(f)
