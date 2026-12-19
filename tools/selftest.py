#!/usr/bin/env python3
"""Unit selftests for the tools/gxda library. Run: make check-tools"""

import os
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, ldlayout, ldruns, levers, locations, pngio, slug, sprites, textcodec  # noqa: E402
from gxda.textcodec import EncodeError  # noqa: E402
import preprocessor  # noqa: E402


class TestPreprocessor(unittest.TestCase):
    def test_namespaces_local_labels_by_source_file(self):
        source = '.L_exit:\n    b .L_exit\n'
        self.assertEqual(
            preprocessor.process(source, 'incrementDP.S'),
            '.L_incrementDP_exit:\n    b .L_incrementDP_exit\n')


class TestTextCodec(unittest.TestCase):
    def test_plain_ascii(self):
        self.assertEqual(textcodec.encode('Draw'), b'Draw')

    def test_escape_tokens_pass_through(self):
        self.assertEqual(textcodec.encode('A\\x0eB'), b'A\x0eB')

    def test_non_ascii_is_sjis(self):
        self.assertEqual(textcodec.encode('十代'), '十代'.encode('shift_jis'))

    def test_mixed(self):
        out = textcodec.encode('@5%s@7\\xf0\\x80')
        self.assertEqual(out, b'@5%s@7\xf0\x80')

    def test_terminator(self):
        self.assertEqual(textcodec.encode('Hi\\x00', terminator=True), b'Hi\x00')
        self.assertEqual(textcodec.encode('Hi', terminator=True), b'Hi\x00')

    def test_strict_rejects_unencodable(self):
        with self.assertRaises(EncodeError):
            textcodec.encode('\U0001F600')  # emoji: not in Shift-JIS

    def test_undecodable_sjis_pair_escapes(self):
        text = textcodec.decode(bytes.fromhex('8740'))
        self.assertEqual(text, '\\x87\\x40')
        self.assertEqual(textcodec.encode(text), bytes.fromhex('8740'))

    def test_jp_pool_round_trip(self):
        raw = bytes.fromhex('f284f299f08bf1d0f0848a8b')
        text = textcodec.decode_jp(raw)
        self.assertEqual(text, 'ブルーア・\\x8a\\x8b')
        self.assertEqual(textcodec.encode_jp(text), raw)

    def test_gas_asciz_octal_disambiguation(self):
        # '\xae' followed by 'D' would parse as \xaeD; must become octal \256
        self.assertEqual(textcodec.gas_asciz('\\xaeDraw'), '\\256Draw')

    def test_gas_asciz_quotes_and_escapes(self):
        self.assertEqual(textcodec.gas_asciz('a"b\\c'), 'a\\"b\\\\c')

    def test_gas_asciz_token_passthrough(self):
        self.assertEqual(textcodec.gas_asciz('@5\\xf0\\xae@7'), '@5\\xf0\\xae@7')

    def test_decode_control_bytes(self):
        # f0 ae is registered -> named token
        self.assertEqual(textcodec.decode(b'A\xf0\xae'), 'A{{effect_separator}}')
        # unknown f0 pair stays raw escapes
        self.assertEqual(textcodec.decode(b'A\xf0\x01'), 'A\\xf0\\x01')

    def test_token_encode(self):
        self.assertEqual(textcodec.encode('{{separator_2}}'), b'\xf0\x80')
        self.assertEqual(
            textcodec.encode('a {{plus}} b', terminator=True),
            b'a \xf0\x9d b\x00')
        self.assertEqual(textcodec.encode('{{alpha_suffix}}'), b'\xf2\xa4')

    def test_unknown_user_code_rejected(self):
        with self.assertRaises(EncodeError):
            textcodec.encode('\\xf0\\x99')      # not in sjis_ext.json
        with self.assertRaises(EncodeError):
            textcodec.gas_asciz('\\xf1\\x23')

    def test_gas_asciz_resolves_tokens(self):
        out = textcodec.gas_asciz('x{{effect_separator}}y')
        self.assertIn('\\xf0\\xae', out)

    def test_unknown_token_rejected(self):
        with self.assertRaises(EncodeError):
            textcodec.encode('{{nope}}')


class TestSlug(unittest.TestCase):
    def test_basic(self):
        self.assertEqual(slug.slugify('Blue-Eyes White Dragon'),
                         'blue_eyes_white_dragon')

    def test_strip_escapes(self):
        self.assertEqual(slug.slugify('Kuwagata \\xf2\\xa4',
                                      strip_escapes=True), 'kuwagata')
        self.assertEqual(
            slug.slugify('Kuwagata \\xf2\\xa4', strip_escapes=False),
            'kuwagata_xf2_xa4')

    def test_fallback(self):
        self.assertEqual(slug.slugify('!!!', fallback='card'), 'card')

    def test_unique_slugs_numbering_matches_legacy(self):
        self.assertEqual(slug.unique_slugs(['A B', 'A B'], prefix='card'),
                         ['card_a_b', 'card_a_b_1'])

    def test_unique_slugs_empty_prefix(self):
        self.assertEqual(slug.unique_slugs(['Jaden'], prefix='')[0], 'jaden')


class TestJsonc(unittest.TestCase):
    def test_full_line_and_trailing_comments(self):
        import tempfile
        src = '''[
  // leading comment
  ["a", "0x10"],  // trailing
  ["b", "//not a comment"]  // real comment
]'''
        with tempfile.NamedTemporaryFile('w', suffix='.jsonc', delete=False,
                                         encoding='utf-8') as f:
            f.write(src)
            path = f.name
        try:
            data = jsonc.load_jsonc(path)
        finally:
            os.unlink(path)
        self.assertEqual(data[0], ['a', '0x10'])
        self.assertEqual(data[1][1], '//not a comment')

    def test_duplicate_keys_rejected(self):
        with tempfile.NamedTemporaryFile('w', suffix='.jsonc', delete=False,
                                         encoding='utf-8') as f:
            f.write('{"a": 1, // first\n "a": 2}')
            path = f.name
        try:
            with self.assertRaises(ValueError):
                jsonc.load_jsonc(path)
        finally:
            os.unlink(path)


class TestLocations(unittest.TestCase):
    def test_jsonc_derives_ids_areas_and_thumbnail_names(self):
        rows = locations.load()
        self.assertEqual(len(rows), 26)
        self.assertEqual(rows[0]['code'], 0)
        self.assertEqual(rows[0]['area'], 'Duel Academy')
        self.assertEqual(rows[9]['code'], 9)
        self.assertEqual(rows[9]['area'], "Obelisk Blue - Boys' Dorm")
        self.assertEqual(
            rows[9]['asset_name']['morning'],
            "Obelisk Blue - Boys' Dorm (Front of Dorm) [Morning]")

    def test_jsonc_derives_rom_title_views(self):
        data = locations.load_data()
        self.assertEqual(
            locations.area_titles(data),
            ['Duel Academy', "Obelisk Blue - Boys' Dorm",
             "Obelisk Blue - Girls' Dorm", 'Ra Yellow Dorm',
             'Slifer Red Dorm', 'Ocean', 'Volcano', 'Harbor'])
        self.assertEqual(
            locations.short_titles(data),
            ['Slifer Red', 'Ra Yellow', 'Obelisk Blue'])
        self.assertEqual(data['extras']['zane_room'], "Zane's Room")


class TestSpriteLayouts(unittest.TestCase):
    def test_darkfunction_round_trip(self):
        # duplicate frame 2 (= frame 0) used by a step, out-of-order and
        # unused frames, flips and per-object palettes must all survive
        a = {'tile': [4, 7], 'x': -3, 'y': 9, 'size': '32x8', 'flip': 'h', 'pal': 10}
        b = {'tile': [0, 0], 'x': 0, 'y': 0, 'size': '64x32'}
        lay = {'frames': [[a, b], [b], [a, b], [a]],
               'anims': [{'steps': [[2, 5], [1, 3], [0, 8]]}, {'steps': [[1, 1]]}]}
        xml = sprites.to_darkfunction(lay, 'x.png', 128, 64, 'x.sprites')
        back = sprites.from_darkfunction(*xml)
        self.assertEqual(sprites.pack(back), sprites.pack(lay))


class TestApng(unittest.TestCase):
    def test_round_trip(self):
        frames = [bytes([0, 1, 2, 3]), bytes([3, 2, 1, 0]), bytes(4)]
        pal = [(0, 0, 0), (255, 0, 0), (0, 255, 0), (0, 0, 255)]
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, 'a.png')
            pngio.write_apng_indexed(path, 2, 2, frames, pal, [(1, 15)] * 3, transparent=[0])
            got = [bytes(im.value(x, y)[0] for y in range(2) for x in range(2))
                   for im in pngio.read_apng_frames(path)]
        self.assertEqual(got, frames)


class TestCoverage(unittest.TestCase):
    @staticmethod
    def _load():
        import coverage as cov_mod
        return cov_mod

    def test_strip_comments(self):
        cov = self._load()
        self.assertEqual(cov.strip_comments('a @ b'), 'a ')
        self.assertEqual(cov.strip_comments('.asciz "x @ y"'),
                         '.asciz "x @ y"')
        self.assertEqual(cov.strip_comments('@ .include "z"'), '')

    def test_eval_expr(self):
        cov = self._load()
        self.assertEqual(cov.eval_expr('0x0000C0'), 0xC0)
        self.assertEqual(cov.eval_expr('3339832+40960'), 3380792)
        self.assertEqual(cov.eval_expr('0x10 << 2 | 1'), 65)
        self.assertIsNone(cov.eval_expr(''))

    def test_merge_intervals(self):
        cov = self._load()
        merged = cov.merge_intervals([(10, 20), (15, 30), (5, 8), (100, 110)])
        self.assertEqual(merged, [[5, 8], [10, 30], [100, 110]])

    def test_scan_finds_incbin_regions(self):
        cov = self._load()
        with tempfile.TemporaryDirectory() as td:
            inc = os.path.join(td, 'part.S')
            with open(inc, 'w') as f:
                f.write('.incbin "original.gba", 0x100, 0x50\n'
                        '.byte 1,2,3\n'
                        '@ .incbin "original.gba", 0x999, 1\n'
                        '.include "sub.S"\n')
            with open(os.path.join(td, 'sub.S'), 'w') as f:
                f.write('.incbin "original.gba", 0x200\n')
            intervals = []
            cov.scan_file(inc, 0x400, intervals, set())
            merged = cov.merge_intervals(intervals)
            self.assertEqual(merged, [[0x100, 0x150], [0x200, 0x400]])


class TestRamInventory(unittest.TestCase):
    def test_mask_field(self):
        import ram_inventory as ri
        self.assertEqual(ri.mask_field(0x7FF, 32), (0, 11))
        self.assertEqual(ri.mask_field(~0xFFE007FF, 32), (11, 10))
        self.assertEqual(ri.mask_field(~-33, 8), (5, 1))      # movs #33; neg; and = clear bit 5
        self.assertIsNone(ri.mask_field(0x5, 8))              # not one run of bits

    def test_bitfields(self):
        import ram_inventory as ri
        src = (".thumb\n    ldr\tr4, =0x0200A270\n    ldr\tr1, [r4, #0]\n    ldr\tr2, =0xFFE007FF\n"
               "    and\tr1, r2\n    orr\tr1, r0\n    str\tr1, [r4, #0]\n"
               "    ldrb\tr0, [r4, #8]\n    lsl\tr0, r0, #26\n    asr\tr0, r0, #27\n")
        with tempfile.NamedTemporaryFile('w', suffix='.S', delete=False) as f:
            f.write(src)
        acc, lits, fields = [], [], []
        ri.scan(f.name, {}, acc, lits, fields)
        os.remove(f.name)
        self.assertIn((0x0200A270, 4, 11, 10, 'u', 'W', os.path.basename(f.name)[:-2]), fields)
        self.assertIn((0x0200A278, 1, 1, 5, 's', 'R', os.path.basename(f.name)[:-2]), fields)


class TestLiftConvert(unittest.TestCase):
    def test_pools(self):
        import lift
        out = lift.convert(".file \"x.S\"\n.thumb\n    ldr\tr0, =Foo\n    ldr\tr1, =Foo + 4\n"
                           "    ldr\tr2, =Foo\n    bx\tlr\n    .ltorg\n", 'F_X')
        self.assertIn('F_X:', out)
        self.assertEqual(out.count('.word Foo\n'), 1)            # identical expressions share a word
        self.assertIn('.word Foo + 4', out)
        self.assertNotIn('=', out)


class TestLiftArity(unittest.TestCase):
    def test_arity(self):
        import lift
        fcm = "F:\n    add\tr2, r0, #0\n    add\tr0, r1, #1\n    strh\tr0, [r2, #0]\n    bx\tlr\n"
        self.assertEqual(lift.arity(fcm, {}), 2)
        call = "    push\t{lr}\n    movs\tr1, #0\n    bl\tG\n    pop\t{r0}\n    bx\tr0\n"
        self.assertEqual(lift.arity(call, {'G': 3}), 3)    # r0 and r2 pass through to G
        self.assertEqual(lift.arity(call, {'G': 1}), 1)



class TestLevers(unittest.TestCase):
    def test_variants(self):
        s = ('int f(u8 *p, int n) {\n    u8 a;\n    int b;\n    int i;\n    for (i = 0; i < n; i++) {\n'
             '        a += p[i];\n    }\n    if (a && n) {\n        b = a;\n    }\n    b = a + 1;\n    return b;\n}\n')
        v = levers.variants(s)
        self.assertTrue(any('while (i < n)' in x for x in v))         # for -> while
        self.assertTrue(any('if (a) { if (n)' in x for x in v))      # && -> nested if
        self.assertTrue(any('    int a;' in x for x in v))           # u8 -> int
        self.assertTrue(any('int i;\n    int b;' in x for x in v))   # declaration swap
        self.assertTrue(any('return a + 1;' in x for x in v))        # temporary dropped
        self.assertTrue(any('(u16)(a + 1)' in x for x in v))         # cast


class TestLdLayout(unittest.TestCase):
    def test_compress_prefix_patterns(self):
        uni = ['func/_F_08001000', 'func/_F_08001100', 'func/_F_08001200', 'func/_F_08002000']
        self.assertEqual(ldlayout.compress(uni[:3], uni), ['SORT_BY_NAME(tmp/obj/func/_F_08001*.o)(.rom)'])
        self.assertEqual(ldlayout.compress(uni[:2], uni), ['tmp/obj/func/_F_08001000.o(.rom)',
                                                           'tmp/obj/func/_F_08001100.o(.rom)'])
        uni2 = uni + ['func/_F_08001010']
        self.assertEqual(ldlayout.compress(['func/_F_08001000', 'func/_F_08001010'], sorted(uni2)),
                         ['SORT_BY_NAME(tmp/obj/func/_F_080010*.o)(.rom)'])


class TestLdRuns(unittest.TestCase):
    def test_parse_include(self):
        self.assertEqual(ldruns.parse_include('tmp/generated/ld/ui_gfx/grass.ld'), ('ui_gfx', 'grass'))
        self.assertEqual(ldruns.parse_include(ldruns.UNPLACED_PATH), (None, ldruns.UNPLACED))
        self.assertIsNone(ldruns.parse_include('src/ld/boot.ld'))

    def test_run_of(self):
        self.assertIsNone(ldruns.run_of(None, 'tiles', 'x'))
        self.assertEqual(ldruns.run_of('a', 'layout', 'x'), 'a')
        self.assertEqual(ldruns.run_of({'tiles': 'a', 'palettes': 'b'}, 'palettes', 'x'), 'b')
        with self.assertRaises(AssertionError):
            ldruns.run_of({'tiles': 'a'}, 'layout', 'x')

    def test_rom_objects_placed_once(self):
        from gxda import paths
        objs = paths.rom_object_paths()     # also checks every run is INCLUDEd once
        self.assertEqual(len(objs), len(set(objs)))


class TestDemoteLabels(unittest.TestCase):
    def test_demote_renames_definition_and_uses_only(self):
        import demote_labels
        src = 'F_1:\n    b F_2\nF_2:\n    bl F_20\n    .word F_2+1\n    b .L_F_2x\n'
        self.assertEqual(demote_labels.demote(src, ['F_2']),
                         'F_1:\n    b .L_F_2\n.L_F_2:\n    bl F_20\n    .word .L_F_2+1\n    b .L_F_2x\n')


class TestFieldOffsets(unittest.TestCase):
    def test_named_address_field_and_untracked(self):
        import name_literals as nl
        vals = {'Blk': 0x02000000, 'Day': 0x02000100}
        names = {0x02000000: 'Blk', 0x02000100: 'Day'}
        offs = {'Blk': {0x40: 'Blk_unk_40'}}
        lines = ['    ldr r1, =Blk', '    ldr r0, =0x100', '    add r0, r1, r0',    # -> Day - Blk
                 '    ldr r2, =0x40', '    add r2, r1',                               # -> Blk_unk_40
                 '    ldr r3, =0x44', '    add r3, r1',                               # no field: raw
                 'F_1:', '    ldr r0, =0x40', '    add r0, r1']                      # base lost at a label
        self.assertEqual(nl.field_offsets(lines, names, vals, offs), [(1, 'Day - Blk'), (3, 'Blk_unk_40')])

    def test_one_spelling_per_pool(self):
        import name_literals as nl
        lines = ['    ldr r0, =0x40', '    ldr r1, =0x40',     # both renamed: one entry stays
                 '    ldr r2, =0x44', '    ldr r3, =0x44',     # one stays raw: would add a word
                 '    .ltorg', '    ldr r0, =0x48', '    ldr r1, =SIZE']   # SIZE = 0x48 by name
        hits = [(0, 'Blk_a'), (1, 'Blk_a'), (2, 'Blk_b'), (5, 'Blk_c')]
        self.assertEqual(nl.same_pool_spelling(lines, hits, {'SIZE': 0x48}), [(0, 'Blk_a'), (1, 'Blk_a')])


    def test_bitfield_masks(self):
        import name_literals as nl
        bits = {'Blk': {0x14: [(4, 14, 0x1FC000, 'Blk_f')]}}
        lines = ['    ldr r3, =Blk', '    ldr r1, [r3, #20]', '    ldr r2, =0xFFE03FFF',   # read side: load
                 '    and r1, r2', '    str r1, [r3, #20]',
                 '    ldr r0, =0x1FC000', '    and r0, r1',                               # r1 still the unit
                 '    ldr r4, [r3, #16]', '    ldr r2, =0xFFE03FFF', '    and r4, r2']   # other unit: raw
        self.assertEqual(nl.field_masks(lines, {'Blk': 0x02000000}, {}, bits),
                         [(2, '~Blk_f_MASK'), (5, 'Blk_f_MASK')])


class TestPermutedSource(unittest.TestCase):
    def test_top_items(self):
        import lift
        c = 'typedef unsigned char u8;\nstruct A\n{\n  u8 x;\n};\nextern u8 B[];\nint F(int a)\n{\n  if (a) { return 1; }\n  return 0;\n}\n'
        items = lift.top_items(c)
        self.assertEqual(len(items), 4)
        self.assertEqual([lift.item_name(x) for x in items], ['u8', 'struct A', 'B', 'F'])


class TestFlagClimb(unittest.TestCase):
    def test_combines_groups(self):
        import lift
        want = {'-O1', '-g', '-fno-gcse'}
        self.assertEqual(lift.flag_climb(lambda f: len(want ^ set(f))), (0, ['-O1', '-g', '-fno-gcse']))

    def test_pair_across_a_plateau(self):
        import lift
        # neither flag alone changes anything; together they match
        ev = lambda f: 0 if {'-g', '-fforce-addr'} <= set(f) and '-O2' in f else 5
        self.assertEqual(lift.flag_climb(ev), (0, ['-O2', '-g', '-fforce-addr']))

if __name__ == '__main__':
    unittest.main(verbosity=2)
