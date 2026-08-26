#!/usr/bin/env python3
"""Unit selftests for the tools/gxda library. Run: make check-tools"""

import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, slug, textcodec  # noqa: E402
from gxda.textcodec import EncodeError  # noqa: E402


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


if __name__ == '__main__':
    unittest.main(verbosity=2)
