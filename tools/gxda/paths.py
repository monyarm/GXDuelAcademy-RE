"""Repo layout constants (single source of truth)."""

import os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC_DIR = os.path.join(ROOT, 'src')
DATA_DIR = os.path.join(SRC_DIR, 'data')
ASM_DIR = os.path.join(SRC_DIR, 'asm')
PNG_DIR = os.path.join(SRC_DIR, 'png')
GENERATED_DIR = os.path.join(ROOT, 'tmp', 'generated')
# C headers generated from ROM-derived data (card_types.h): not committed, on the C include path
GENERATED_INCLUDE_DIR = os.path.join(GENERATED_DIR, 'include')
EXTRACT_DIR = os.path.join(ROOT, 'extract')
ROMS_DIR = os.path.join(ROOT, 'roms')
ROM_PATH = os.path.join(ROMS_DIR, 'us.gba')

LINKER_SCRIPT = os.path.join(SRC_DIR, 'linker.ld')   # the ROM's objects in order
CARD_JSON = os.path.join(DATA_DIR, 'card.json')
CHARACTERS_JSON = os.path.join(DATA_DIR, 'characters.json')
SHOP_JSON = os.path.join(DATA_DIR, 'shop.json')
SHOP_DIR = os.path.join(DATA_DIR, 'shop')      # one JSON per booster pack
TYPES_JSON = os.path.join(DATA_DIR, 'races.csv')  # legacy pointer; see gxda.types
TYPE_CSVS = ('races.csv', 'attributes.csv', 'categories.csv',
             'spelltrap_subtypes.csv')
SJIS_EXT_JSON = os.path.join(DATA_DIR, 'sjis_ext.json')
DECKS_DIR = os.path.join(DATA_DIR, 'decks')

ROM_BASE = 0x08000000


def off(bus_addr: int) -> int:
    """GBA bus address -> ROM file offset."""
    assert bus_addr >= ROM_BASE, hex(bus_addr)
    return bus_addr - ROM_BASE


def generated(name: str) -> str:
    return os.path.join(GENERATED_DIR, name)


FUNC_DIR = os.path.join(ASM_DIR, 'func')
C_DIR = os.path.join(SRC_DIR, 'c')
INCLUDE_DIR = os.path.join(SRC_DIR, 'include')


def func_sources() -> dict:
    """{stem: path relative to src/asm/func without .S} for every function source,
    subfolders included (stems are unique: the preprocessor namespaces .L labels by
    file stem)."""
    out = {}
    for root, _, files in os.walk(FUNC_DIR):
        for f in files:
            if f.endswith('.S'):
                rel = os.path.relpath(os.path.join(root, f[:-2]), FUNC_DIR)
                assert f[:-2] not in out, f'duplicate function stem {f[:-2]}'
                out[f[:-2]] = rel
    return out


def layout_files() -> list:
    """Files that describe the ROM layout: the linker script, then every data source
    (src/asm/data/**, the wrapper sources that place generated data among them)."""
    import glob
    return [LINKER_SCRIPT] + sorted(glob.glob(os.path.join(SRC_DIR, 'ld', '*.ld'))) + sorted(glob.glob(os.path.join(ASM_DIR, 'data', '**', '*.S'), recursive=True))


OBJECT_RE = __import__('re').compile(
    r'^\s*(?:SORT_BY_NAME\((tmp/obj/\S+?)\)|(tmp/obj/\S+?))\(\.rom\)|^\s*INCLUDE\s+(\S+)', __import__('re').M)


_listings = {}


def rom_object_paths(script: str = None, _included: list = None) -> list:
    """Object paths (tmp/obj/<path>.o) the linker script places, in ROM order: follows
    INCLUDE (a generator's tmp/generated/ld/<tool>/<run>.ld is computed from its config,
    gxda.ldruns) and expands SORT_BY_NAME(tmp/obj/<prefix>*.o) against the function sources."""
    from gxda import ldruns
    top, included = _included is None, [] if _included is None else _included
    out = []
    for pat, obj, inc in OBJECT_RE.findall(open(script or LINKER_SCRIPT).read()):
        if inc and ldruns.parse_include(inc):
            included.append(ldruns.parse_include(inc))
            out += ldruns.objects(*ldruns.parse_include(inc))
        elif inc:
            out += rom_object_paths(os.path.join(ROOT, inc), included)
        elif obj:
            out.append(obj)
        else:   # SORT_BY_NAME(tmp/obj/<dir>/<prefix>*.o): one listing per directory
            d, prefix = os.path.split(pat[len('tmp/obj/'):-len('*.o')])
            if d not in _listings:
                _listings[d] = sorted(f[:-2] for f in os.listdir(os.path.join(ASM_DIR, d)) if f.endswith('.S'))
            out += [f'tmp/obj/{d}/{f}.o' for f in _listings[d] if f.startswith(prefix)]
    if top and script is None:
        ldruns.check(included)
        _listings.clear()
    return out


def rom_objects() -> list:
    """[(include name, source path)] of the objects the linker script places, in ROM order:
    tmp/obj/<path>.o comes from src/asm/<path>.S, tmp/generated/<path>.S or, for C,
    tmp/generated/c/<path>.s (source path None while a generated file is missing)."""
    out = []
    for o in rom_object_paths():
        p = o[len('tmp/obj/'):-len('.o')]
        name = p + ('.s' if p.startswith('c/') else '.S')
        src = next((c for c in (os.path.join(ASM_DIR, name), os.path.join(GENERATED_DIR, name))
                    if os.path.exists(c)), None)
        out.append((name, src))
    return out


def c_include_args(region: str = 'us') -> list:
    """The preprocessor options every C compile of the game code uses (the Makefile's C rule too): the
    include path, and REGION_EU and REGION_JP as 0 or 1."""
    return ['-I', INCLUDE_DIR, '-I', GENERATED_INCLUDE_DIR,
            *(f'-DREGION_{r.upper()}={int(r == region)}' for r in ('eu', 'jp'))]
