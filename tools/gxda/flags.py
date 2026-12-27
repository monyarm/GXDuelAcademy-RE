"""flags.jsonc access helpers."""

import os

from gxda import jsonc, paths

FLAGS_JSON = os.path.join(paths.DATA_DIR, 'flags.jsonc')


def load() -> list:
    """The flag records ({id, name?, description?}) in id order."""
    data = jsonc.load_jsonc(FLAGS_JSON)
    assert isinstance(data, dict) and isinstance(data.get('flags'), list), 'flags.jsonc: expected {flags: [...]}'
    return data['flags']


def names() -> dict:
    """flag id -> name for defined flags."""
    return {entry['id']: entry['name'] for entry in load() if entry.get('name')}
