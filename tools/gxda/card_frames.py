"""The frames cards are drawn in: columns `frame` and `frame_scene` of the types and monster
categories (races.csv, categories.csv).  Gives the names of their palettes and the C header that
picks a card's frame."""

from gxda import types


def load() -> list:
    """The categories and types with a frame, by frame number."""
    t = types.Types()
    for c in t.categories:
        assert c['code'] in (None, c['frame']), f'{c["key"]}: the frame of a category must be its code'
    frames = sorted((r for r in t.categories + t.races if r['frame'] is not None), key=lambda r: r['frame'])
    assert len({r['frame'] for r in frames}) == len(frames), 'two frames have the same number'
    return frames


def palette_names(entry: dict) -> list:
    """The names of an entry's palettes: its "names", then with "names_from": "card_frames" the frames
    not among them."""
    names = entry.get('names', [])
    if entry.get('names_from') == 'card_frames':
        names = names + [f['key'] for f in load() if f['key'] not in names]
    return names


def scenes() -> dict:
    """{scene stem: [the frames drawn with it]}"""
    out = {}
    for f in load():
        out.setdefault(f['frame_scene'], []).append(f['key'])
    return out


def header(banner: str) -> str:
    frames = load()
    label = {f['key']: 'scene_' + f['frame_scene'].split('/', 1)[1].replace('/', '_') for f in frames}

    def item(f: dict) -> str:
        return f'X({f["key"].upper()}, {f["key"]}, {label[f["key"]]}, ##__VA_ARGS__)'

    def each(name: str, some: list) -> list:
        return [f'#define {name}(X, ...) \\', *(f'    {item(f)} \\' for f in some[:-1]), f'    {item(some[-1])}']

    t = types.Types()
    default, *categories = [f for f in frames if f in t.categories and f['code'] is not None]
    of_types = [f for f in frames if f in t.races]
    token = next(i for i, f in enumerate(frames) if f['key'] == 'token')
    return '\n'.join([
        banner, '#ifndef CARD_FRAMES_H', '#define CARD_FRAMES_H', '',
        '/* the frame a card is drawn with (GetCardFrame): a monster\'s is its category */',
        'enum CardFrame', '{', *(f'    CARD_FRAME_{f["key"].upper()} = {f["frame"]},' for f in frames), '};', '',
        '/* the frames\' palettes lie in the order of the frames; the place of the Tokens\' */',
        f'#define CARD_FRAME_PALETTE_TOKEN {token}', '',
        *(f'extern const u8 {name}[];' for name in dict.fromkeys(label.values())),
        *(f'extern const u16 card_frame_palettes_{f["key"]}[];' for f in frames), '',
        "/* the small pictures' frames: the palettes in the same order */",
        f'#define SMALL_FRAME_PALETTES ui_card_info_frame_small_pal_{frames[0]["key"]}',
        'extern const u16 SMALL_FRAME_PALETTES[][16];', '',
        '/* X(NAME, name, scene, more arguments) for each frame: of the types that have their own, in both orders, and of',
        '   the monster categories but the first, which is the one a monster has otherwise */',
        *each('EACH_TYPE_FRAME', of_types), *each('EACH_TYPE_FRAME_REVERSED', of_types[::-1]),
        *each('EACH_CATEGORY_FRAME', categories), f'#define DEFAULT_CATEGORY_FRAME(X, ...) {item(default)}',
        '', '#endif']) + '\n'
