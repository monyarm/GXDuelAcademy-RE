#!/usr/bin/env python3
"""Unit selftests for the tools/gxda library. Run: make check-tools"""

import json
import os
import re
import sys
import tempfile
import unittest
import unittest.mock

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import validate_data
from gxda import archetypes, card_tables, cards, cardtext, cdata, duels, eventcheck, eventfile, eventids, events, eventtext, jsonc, ldlayout, ldruns, levers, locations, paths, pngio, regions, rom, shop, slug, songs, sprites, textcodec, textpool  # noqa: E402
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
        self.assertEqual(slug.slugify("Dorothy's Gift"), 'dorothys_gift')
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


class TestShopPacks(unittest.TestCase):
    def test_ids_and_file_names(self):
        packs = shop.packs()
        with tempfile.TemporaryDirectory() as d:
            def write(name, pack):
                with open(os.path.join(d, name), 'w', encoding='utf-8') as f:
                    json.dump(pack, f)
            for p in packs:
                write(os.path.basename(shop.pack_path(p)), p)
            self.assertEqual(shop.packs(d), packs)
            for name in ('Zebra', 'Apple'):                 # without an id: last, by name
                write(name.lower() + '.json', {'name': name})
            self.assertEqual([p['name'] for p in shop.packs(d)[-3:]], [packs[-1]['name'], 'Apple', 'Zebra'])
            first = os.path.basename(shop.pack_path(packs[0]))
            write(first, {**packs[0], 'id': 1})             # an id given twice
            self.assertRaises(AssertionError, shop.packs, d)
            write(first, {**packs[0], 'name': 'Other'})     # the name of another file
            self.assertRaises(AssertionError, shop.packs, d)


class TestTextPool(unittest.TestCase):
    def test_id_without_a_string_takes_the_next_one(self):
        run = cdata.CData().label('area_0').text('Ab', 'us').label('area_1').text('C', 'us')
        pool, offsets = textpool.pool_cdata({0: 'Hi', 3: 'Same', 4: 'Same', 8: ''}, {5: run}, 'us')
        # 0 "Hi\\0" + pad, 3 and 4 kept apart though equal, the run at 5 and 6, 8 for 7 too
        self.assertEqual(offsets, [0, 4, 4, 4, 10, 16, 20, 22, 22])
        self.assertEqual(pool.label_names(), ['EVENT_DATA', 'text_0', 'text_3', 'text_4', 'area_0', 'area_1', 'text_8'])
        self.assertRaises(AssertionError, textpool.pool_cdata, {6: 'x'}, {5: run}, 'us')

    def test_labels_are_unique(self):
        labels = list(textpool.labels().values())
        self.assertEqual(len(labels), len(set(labels)))
        self.assertEqual(textpool.label(500), 'str_dorothy_welcome')


class TestCardText(unittest.TestCase):
    CARDS = [{'name': 'Umi', 'name_jp': '\u6d77', 'description': '<~> and <big_eye>: 1 ATK, {raw DEF}, {quoted Toon} {name Token}',
              'description_jp': '<big_eye>\uff11\uff12{raw \uff13}'}, {'name': 'Big Eye', 'name_jp': '\u773c', 'description': '', 'description_jp': ''}]

    def test_codes(self):
        us, jp = cardtext.expand(self.CARDS), cardtext.expand(self.CARDS, 'jp')
        self.assertEqual(us[0], '@5"Umi"@7 and @5"Big Eye"@7: 1 @4ATK@7, DEF, "@7Toon"@7 @5"Token"@7')
        self.assertEqual(jp[0], '@5\u300c\u773c\u300d@7@6\uff11\uff12@7\uff13')
        self.assertEqual(cardtext.collapse(self.CARDS, us), [c['description'] for c in self.CARDS])
        self.assertEqual(cardtext.collapse(self.CARDS, jp, 'jp'), [c['description_jp'] for c in self.CARDS])
        self.assertRaisesRegex(AssertionError, 'unknown card', cardtext.expand, [{**self.CARDS[0], 'description': '<nope>'}])


class TestEventFiles(unittest.TestCase):
    SRC = """\
event 7:
    stage:
        npc jaden happy center
    jaden "Hi, {player}!" pause

    jaden sad "Bye." break
    jaden "{red}<kuriboh>{/}"
    say jaden "New."
    ask "Go?":
        no: jump out
    give_dp 15000
    menu "Which?":
        "A":
            end
        "B"
    jump out

label out:
    "..."
    end

cut:
    "Gone"
    say "Gone too"
"""

    def parse(self, src):
        return eventfile.parse(src, 'x')

    def test_texts(self):
        texts = [t.code() for s in self.parse(self.SRC) for t in s.texts()]
        self.assertRegex(texts[0], r'^Hi, \$p00!#k#>0_014Bye\.#r\$C2\$c\d{4}\$C1$')
        self.assertEqual(texts[1:], ['New.', 'Go?', 'Which?', 'A', 'B', '...'])
        self.assertEqual([t.code() for t in self.parse(self.SRC)[0].cut], ['Gone', 'Gone too'])

    def test_text_codes_round_trip(self):
        for code in ('$C2Hi$C1#r#>0_021Yo #>1_2003#k$t#r#e', '@3x@7 $s06$S06$l01$L$Y$y2$m00101', '$C2open#n$q @1#>0_991'):
            self.assertEqual(eventtext.encode(eventtext.decode(code, 2), 2), code)
        self.assertEqual(eventtext.decode_mail('at $m, $p#n$p01'), 'at {place}, {player}#n{jaden}')
        self.assertEqual(eventtext.encode_mail('at {place}, {player}#n{jaden}'), 'at $m, $p#n$p01')

    def test_numbers_and_ids(self):
        ids = {'cut': {'7': [500]}, 'unreachable': {}, 'first_text': 100, 'shared': [], 'next': [], 'numbers': {}, 'texts': {},
               'repeat': {'script': 0, 'scripts': 1, 'texts': 1, 'times': 1}}
        numbers, texts = eventids.assign([self.parse('event 8:\n    "x"\n    end\n'), self.parse(self.SRC)], ids, {101})
        self.assertEqual({n: s.path for n, s in numbers.items()},
                         {7: 'event first_allowance', 8: 'event allowance', 9: 'event first_allowance > 1', 10: 'label out'})
        self.assertEqual(sorted(texts), [100, *range(102, 110), 500])
        self.assertEqual([[c[0] for c in numbers[n].commands[-2:]] for n in (7, 9)], [['goto', 'end'], ['end']])
        ids |= {'unreachable': {'none': [7]}, 'numbers': {'7': {'1': 20}}, 'texts': {'7': {'1': 300}}}
        numbers, texts = eventids.assign([self.parse(self.SRC)], ids, set())
        self.assertEqual(list(numbers), [7, 20, 21])
        self.assertEqual(numbers[7].commands[-1][0], 'goto')
        self.assertEqual(texts[300].code(), 'New.')

    def test_errors(self):
        for src, message in (('event 1:\n    "x"\n', 'must end'), ('event 1:\n    end\n    wait 3\n', 'never reached'),
                             ('event 1:\n    jump a\n', 'no label'), ('event 1:\n    jadn "x"\n    end\n', 'unknown command'),
                             ('event 1:\n    end\nlabel a:\n    end\n', 'nothing leads'),
                             ('event 1:\n    npc jaden happy middle\n    end\n', 'not a position')):
            self.assertRaisesRegex(AssertionError, message, self.parse, src)

    def test_conditions_round_trip(self):
        src = '''event 9001:
    if not flag got_dorm: jump out
    if has_gift_card

    if has_spare_card:
        no:
            end

    ask_name:
        entered: jump out

    duel jaden:
        win: jump out

        otherwise:
            set_counter test_timer 3

            by_exam_topic:
                battle: jump out
                spells: jump out
                traps: jump out
                direct_damage: jump out
                fusion: jump out
                ritual: jump out
                special_summon: jump out

label out:
end
'''
        scripts = self.parse(src)
        for n, s in enumerate(scripts, 9001):
            s.number = n
        for s in scripts:
            for _, params in s.commands:
                params[:] = [f'@{p.number}' if isinstance(p, eventfile.Script) else p for p in params]
        with unittest.mock.patch.object(eventfile, 'label_names', lambda: {'@9002': 'out', '@9003': 'out'}):
            self.assertEqual(eventfile.dump(scripts), src)

    def test_commands_sugar(self):
        src = '''event 9001:
    window show
    pause 3
    play music 0
    stop music
    play sound 0
    enter 1
    give card 4007
    give pack 0
    fade out 1
    fade in 1 5
    mark met 1
    mark unmet 1
    unlock mail 1
    set flag 1
    clear flag 1
    set rank 1
    set dorm 1
    window hide
end
'''
        commands = self.parse(src)[0].commands[:-1]
        self.assertEqual([name for name, _ in commands],
                         ['window_open', 'wait', 'music', 'stop_music', 'sound', 'goto_room', 'give_card',
                          'give_pack', 'npc_fade_out', 'npc_fade_in', 'mark_met', 'unmet', 'unlock_mail',
                          'set_flag', 'clear_flag', 'set_rank', 'set_dorm', 'window_close'])
        for n, s in enumerate(self.parse(src), 9001):
            s.number = n
        scripts = self.parse(src)
        for n, s in enumerate(scripts, 9001):
            s.number = n
        with unittest.mock.patch.object(eventfile, 'slug', lambda kind, v: str(v)):
            self.assertEqual(eventfile.dump(scripts), src.replace('event 9001:', 'event 9001:'))

    def test_names(self):
        with unittest.mock.patch.dict(events.enums(), event=({5: 'first_night'}, {'first_night': 5})):
            for word in ('first_night', '5'):
                script, = eventfile.parse(f'event {word}:\nend\n', 'test')
                self.assertEqual((script.event, script.path), (5, 'event first_night'))
            self.assertEqual([eventfile.file_name(n) for n in (5, 6)], ['first_night', '0006'])
            self.assertRaisesRegex(AssertionError, 'not a event', eventfile.parse, 'event second_night:\nend\n', 'test')

    def test_scenes(self):
        body = lambda src: self.parse(src)[0].commands[:-1]
        self.assertEqual(body('event 1:\n    syrus enters from left sad to left together\nend\n'),
                         body('event 1:\n    npc syrus sad off_left_2 facing right\n    move syrus left 30 together\n    end\n'))
        own = '''scene <who> greets <friend> [with <text>] [twice]:
    <who> happy <text>
    <who> "Hi, {friend}!"
event 1:
    jaden greets syrus with "Yo."
end
'''
        self.assertEqual([t.code() for t in self.parse(own)[0].texts()], ['#>0_012Yo.#nHi, $p02!'])
        self.assertRaisesRegex(AssertionError, 'calls itself', self.parse, 'scene go on:\n    go on\nevent 1:\n    go on\nend\n')

    def test_returns_after_a_duel(self):
        duel = 'event 1:\n    duel syrus:\n        win: jump won\n        lose, draw:\n            {}wait 3\n            end\nlabel won:\n    end\n'
        first, won, lost = self.parse(duel.format(''))
        self.assertEqual([c[0] for c in won.commands], ['!window', '!npc', 'music', 'end'])
        self.assertEqual(won.commands[1], ['!npc', [1 << 14 | 3 << 8 | 2, 1 << 8 | 1]])
        self.assertEqual([c[0] for c in lost.commands], ['!window', '!npc', 'music', 'wait', 'end'])
        self.assertEqual([c[0] for c in self.parse(duel.format('no_return\n            '))[2].commands], ['wait', 'end'])

    def test_warnings(self):
        src = 'event 1:\n    if flag {}: jump out\n    {}\n    move jaden left 30\nend\nlabel out:\n    end\n'
        self.assertEqual(eventcheck.warnings([self.parse(src.format('got_dorm', 'set_flag got_dorm\n    npc jaden happy center'))]), [])
        messages = eventcheck.warnings([self.parse(src.format('178', 'wait 3').replace('178', '177'))])
        self.assertEqual([m for m in messages if 'on stage' in m], ['x:4: jaden is not on stage (move)'])

    def test_code_flags_resolve_names_and_macros(self):
        names = events.enums()['flag'][1]
        flags_set = eventcheck.code_flags()
        for flag in ('king_of_games_ceremony', 'new_packs_june_planned', 'became_king_of_games'):
            self.assertIn(names[flag], flags_set)

    def test_more_commands_sugar(self):
        src = '''event 9001:
    stage:
        background duel_academy_classroom
        background duel_academy_classroom night

    edit deck
    skill exam
    show test results
    check rank and dorm
    pick gift card
    open tutorial
    enter name
end
'''
        scripts = self.parse(src)
        self.assertEqual([(name, p) for name, p in scripts[0].commands],
                         [('!background', [1027]), ('!background', [1026]), ('edit_deck', []),
                          ('skill_exam', []), ('show_test_results', []), ('rank_dorm_check', []),
                          ('pick_gift_card', []), ('tutorial', []), ('enter_name', []), ('end', [])])
        for n, s in enumerate(scripts, 9001):
            s.number = n
        self.assertEqual(eventfile.dump(scripts), src)

    def test_schedule_round_trip(self):
        src = 'event 9001:\n    schedule meet zane ocean_next_to_ocean night +0 entrance_ceremony\nend\n'
        scripts = self.parse(src)
        self.assertEqual(scripts[0].commands[0], ['appointment', [3, 0, 2 << 12, 36720, 0]])
        self.assertEqual(scripts[0].branches(), [])
        scripts[0].number = 9001
        self.assertEqual(eventfile.dump(scripts), src)

    def test_packed_ranges(self):
        for src, message in (('event 1:\n    npc jaden happy center slot 5\n    end\n', 'outside'),
                             ('event 1:\n    fade in jaden 300\n    end\n', 'outside')):
            self.assertRaisesRegex(AssertionError, message, self.parse, src)

    def test_overlong(self):
        self.assertEqual(eventtext.overlong('a#nb#nc#nd#ke'), 0)
        self.assertEqual(eventtext.overlong('a#nb#nc#nd#ne'), 5)


    def test_ending_and_timed_duel_sugar(self):
        src = ('event 9001:\n'
               '    ending\n'
               '    ending stay_dark\n'
               'end\n')
        scripts = self.parse(src)
        self.assertEqual(scripts[0].commands, [['ending', [0]], ['ending', [1]], ['end', []]])
        scripts[0].number = 9001
        with unittest.mock.patch.object(eventfile, 'slug', lambda kind, v: str(v)):
            self.assertEqual(eventfile.dump(scripts), src)
        src = ('event 9001:\n'
               '    timed_duel 3:\n'
               '        win: jump won\n'
               '        lose: jump lost\n'
               'label won:\n'
               '    end\n'
               'label lost:\n'
               '    end\n')
        scripts = self.parse(src)
        root = scripts[0]
        self.assertEqual(root.commands[0][0], 'timed_duel')
        self.assertEqual(root.commands[0][1][0], 3)
        self.assertIsInstance(root.commands[0][1][1], eventfile.Script)
        self.assertIsInstance(root.commands[0][1][2], eventfile.Script)
        src2 = ('event 9001:\n'
                '    timed_duel 3:\n'
                '        win:\n'
                '            end\n'
                '\n'
                '        otherwise:\n'
                '            pause 4\n'
                '            end\n')
        scripts = self.parse(src2)
        self.assertEqual(scripts[0].commands[0][0], 'timed_duel')
        self.assertEqual(scripts[0].commands[0][1][2], 0)
        scripts[0].number = 9001
        with unittest.mock.patch.object(eventfile, 'slug', lambda kind, v: str(v)):
            self.assertEqual(eventfile.dump([scripts[0]]), src2)

    def test_schedule_target_range(self):
        with self.assertRaisesRegex(AssertionError, 'outside 0..1223'):
            self.parse('event 9001:\n    schedule meet zane ocean_next_to_ocean night +0 1224\nend\n')

    def test_actor_branch_warnings(self):
        src = ('event 1:\n'
               '    npc jaden happy center slot 0\n'
               '    npc syrus happy center slot 0\n'
               'end\n')
        warns = [m for m in eventcheck.warnings([self.parse(src)]) if 'on stage' in m]
        self.assertEqual(warns, ['x:3: syrus is put on stage in slot 0, already used by jaden'])
        src = ('event 1:\n'
               '    npc jaden happy center slot 0\n'
               '    fade out jaden\n'
               '    npc syrus happy center slot 0\n'
               '    expression jaden happy\n'
               'end\n')
        self.assertEqual(eventcheck.warnings([self.parse(src)]), [])
        src = ('event 1:\n'
               '    set_flag got_dorm\n'
               '    set_flag 2\n'
               '    if flag got_dorm:\n'
               '        npc jaden happy center slot 0\n'
               '        end\n'
               '    if flag 2: \n'
               '        npc syrus happy center slot 0\n'
               '        end\n'
               'end\n')
        self.assertEqual(eventcheck.warnings([self.parse(src)]), [])

    def test_format_evt(self):
        src = ('event 9001:  # test\n'
               '\tstage:\n'
               '\t    background duel_academy_classroom  # field   \n'
               '    npc jaden happy center   \n'
               '\n\n\n'
               '    jaden "Hi"  # hello\n'
               '    jaden "Again"\n'
               '    syrus "Hey"\n'
               '    if flag got_dorm:\n'
               '        jump out\n'
               '    ask "Go?":\n'
               '        yes:\n'
               '            wait 3\n'
               '            jump out\n'
               '    end\n'
               'label out:\n'
               '    end   \n')
        expected = ('event 9001:  # test\n'
                    '    stage:\n'
                    '        background duel_academy_classroom  # field\n'
                    '\n'
                    '    npc jaden happy center\n'
                    '\n'
                    '    jaden "Hi"  # hello\n'
                    '    jaden "Again"\n'
                    '\n'
                    '    syrus "Hey"\n'
                    '\n'
                    '    if flag got_dorm: jump out\n'
                    '\n'
                    '    ask "Go?":\n'
                    '        yes:\n'
                    '            wait 3\n'
                    '            jump out\n'
                    '    end\n'
                    '\n'
                    'label out:\n'
                    '    end\n')
        self.assertEqual(eventfile.format_evt(src), expected)
        self.assertEqual(eventfile.format_evt(expected), expected)

    def test_format_evt_files(self):
        import glob
        files = sorted(p for p in glob.glob(os.path.join(paths.DATA_DIR, 'events', '*.evt'))
                       if os.path.basename(p) != 'lib.evt')
        if not files:
            self.skipTest('no extracted event scripts')
        formatted_files = []
        for path in files:
            with open(path, encoding='utf-8') as f:
                src = f.read()
            formatted = eventfile.format_evt(src)
            self.assertEqual(eventfile.format_evt(formatted), formatted)
            before = self.parse(src)
            after = self.parse(formatted)
            self.assertEqual(self._event_snapshot(before), self._event_snapshot(after))
            formatted_files.append(after)
        self.assertEqual(eventcheck.warnings(formatted_files), [])

    def _event_snapshot(self, scripts):
        ids = {id(s): i for i, s in enumerate(scripts)}

        def value(p):
            if isinstance(p, eventfile.Script):
                return ('script', ids.get(id(p), p.path))
            if isinstance(p, eventfile.Text):
                return ('text', tuple(p.lines), p.speaker)
            if isinstance(p, (list, tuple)):
                return tuple(value(x) for x in p)
            return p
        out = []
        for s in scripts:
            out.append((s.path, s.event, s.falls, s.tail,
                        tuple((name, tuple(value(x) for x in params)) for name, params in s.commands),
                        tuple(value(t) for t in s.cut)))
        return out

class TestDuels(unittest.TestCase):
    def test_pairs(self):
        entries = [{}, {'opponent': 'jaden'}, {'same_as': 'exam_traps'}, {'exam': 'spells'}, {'exam': 'traps'},
                   {'pool': 4}, {'name': 'crony', 'opponent': 23}, {'name': 'jaden_final', 'opponent': 'jaden'}]
        self.assertEqual(duels.names(entries), {1: 'jaden', 3: 'exam_spells', 4: 'exam_traps', 6: 'crony', 7: 'jaden_final'})
        self.assertEqual(duels.pairs(entries, {'jaden': 1, 'proctor': 35}),
                         [(0x2000, 0), (0x2001, 0), (0x5023, 1), (0x5023, 0), (0x5023, 1), (0x3004, 0), (0x2017, 1), (0x2001, 2)])
        self.assertRaises(AssertionError, duels.names, [{'opponent': 'jaden'}] * 2)

    def test_case_lists(self):
        entries = [{'opponent': 'jaden', 'music': 'song_44'}, {'opponent': 'syrus', 'music': 'shadow_duel', 'deck': 'yugi'},
                   {'name': 'a', 'music': 'song_44', 'deck': 'yugi', 'both_players': True}]
        music, decks = (lines for _, lines in duels.case_lists(entries))
        self.assertEqual(music, ['case DUEL_SYRUS: PlayMusic(MUSIC_SHADOW_DUEL); break;',
                                 'case DUEL_JADEN: case DUEL_A: PlayMusic(MUSIC_SONG_44); break;'])
        self.assertEqual(decks, ['case DUEL_SYRUS: PRESET_DECK(deck_story_yugi, 27); break;',
                                 'case DUEL_A: PRESET_DECK_BOTH(deck_story_yugi, 27); break;'])
        self.assertRaises(AssertionError, duels.special, entries)


class TestSongFiles(unittest.TestCase):
    def test_order(self):
        layouts = {'zane': {'song': 0, 'name': 'song_00'}, 'duel': {'song': 1, 'name': 'duel'},
                   'a_copy': {'song': 1, 'name': 'duel'}, 'a': {}}
        self.assertEqual(songs.order(layouts), ['zane', 'duel', 'a', 'a_copy'])
        self.assertRaises(AssertionError, songs.order, {'b': {'song': 1}})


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


class TestPaletteHighBits(unittest.TestCase):
    def test_pack_bits_is_lsb_first_and_trims_zeros(self):
        self.assertEqual(pngio.pack_high_bits([0, 0x8000, 0, 0x8000]), b'\x0a')
        self.assertEqual(pngio.pack_high_bits([0, 0, 0]), b'')
        self.assertEqual(pngio.pack_high_bits([0] * 8 + [0x8000]), b'\x00\x01')

    def test_indexed_round_trip_and_missing_bits_default_to_zero(self):
        pal = [(0, 0, 0), (248, 0, 0), (0, 248, 0), (0, 0, 248)]
        words = [0, 0x8000 | 31, 31 << 5, 0x8000 | (31 << 10)]
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, 'a.png')
            pngio.write_indexed(path, 2, 2, bytes([0, 1, 2, 3]), pal,
                                high_bits=pngio.pack_high_bits(words))
            im = pngio.Image(path)
            self.assertEqual([im.high_bit(i) for i in range(4)], [0, 1, 0, 1])
            self.assertEqual([im.palette_word(i) for i in range(4)], words)

            bare = os.path.join(d, 'b.png')
            pngio.write_indexed(bare, 2, 2, bytes([0, 1, 2, 3]), pal)
            im = pngio.Image(bare)
            self.assertEqual([im.high_bit(i) for i in range(4)], [0, 0, 0, 0])

    def test_resize_and_apng_preserve_high_bits(self):
        pal = [(0, 0, 0), (248, 0, 0), (0, 248, 0), (0, 0, 248)]
        high = pngio.pack_high_bits([0, 0x8000, 0x8000, 0])
        with tempfile.TemporaryDirectory() as d:
            src = os.path.join(d, 'a.png')
            pngio.write_indexed(src, 2, 2, bytes([0, 1, 2, 3]), pal, high_bits=high)
            dst = os.path.join(d, 'b.png')
            pngio.resize_indexed(src, dst, 3, 3)
            self.assertEqual(pngio.Image(dst).high_bits, high)

            apng = os.path.join(d, 'c.png')
            frames = [bytes([0, 1, 2, 3]), bytes([3, 2, 1, 0])]
            pngio.write_apng_indexed(apng, 2, 2, frames, pal, [(1, 15)] * 2,
                                     transparent=[0], high_bits=high)
            images = pngio.read_apng_frames(apng)
            self.assertTrue(all(im.high_bits == high for im in images))
            self.assertTrue(all(im.palette_word(1) & 0x8000 for im in images))


class TestUpperNames(unittest.TestCase):
    def test_upper_names(self):
        self.assertEqual(cdata.upper_names(['BASTION', 'QUICK_PLAY', 'BLAIR_1']),
                         ['#define UPPER_Bastion BASTION', '#define UPPER_QuickPlay QUICK_PLAY',
                          '#define UPPER_Blair1 BLAIR_1'])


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

    def test_name_patterns(self):
        cov = self._load()
        hdr = 'struct X\n{\n    s32 life_points;\n    u8 unk_8[0xC];\n    u32 unk_1C_0:6;\n' \
              '    struct DuelCardSlot cards[128];\n};\n'
        self.assertEqual(cov.STRUCT_FIELD.findall(hdr), ['life_points', 'unk_8', 'unk_1C_0', 'cards'])
        self.assertEqual(cov.RAM_EQU.findall('.equ UnkRam_0200A1E2, 0x0200A1E2\n.equ ROM_X, 0x08000000\n'),
                         [('UnkRam_0200A1E2', '0x0200A1E2')])
        self.assertTrue(cov.ANON_FUNC.match('_F_0800C090') and not cov.ANON_FUNC.match('CalculateDP'))
        src = ('u32 F(u32 a0, struct X *card, u8 arg1[4]) {\n}\nvoid G(void)\n{\n}\n'
               'static void H(void (*cb)(int), s16 param_2) {\n}\nextern int D(int z);\n')
        self.assertEqual(cov.c_params(src), ['a0', 'card', 'arg1', 'cb', 'param_2'])
        self.assertTrue(cov.PLACEHOLDER_ARG.match('a3') and not cov.PLACEHOLDER_ARG.match('card'))
        body = 'void f(void) {\n    s32 v0;\n    u8 *p0 = &x;\n    struct T *card;\n    u16 counts[4];\n    v0 = 1;\n}\n'
        self.assertEqual(cov.c_locals(body), ['v0', 'p0', 'card', 'counts'])
        self.assertTrue(cov.PLACEHOLDER_LOCAL.match('temp_r0') and not cov.PLACEHOLDER_LOCAL.match('action'))
        hits = [m[0] for m in cov.C_ADDRESS.finditer('f((void *)0x06000140, 224 << 20, 0x800, x1 << 3)')]
        self.assertEqual(hits, ['0x06000140', '224 << 20'])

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

    def test_weights_add_up(self):
        self.assertEqual(sum(self._load().WEIGHTS.values()), 100)

    def test_report_leaves_out_finished_metrics(self):
        cov = self._load()
        lit = {'literals': 4, 'named': 4, 'placeholder': 0, 'address_literals': 2, 'address_named': 2}
        rep = {'rom_size': 100, 'undecoded': 0, 'decoded': 100, 'regions': [], 'raw_data': {'bytes': 0, 'largest': []},
               'code': {'kinds': {'c': [3, 30], 'asm': [0, 0]}, 'largest_asm': [], 'missing': []},
               'c_addresses': (0, 0), 'names': {'ram': [5, 5], 'args': [1, 2]}}
        self.assertEqual(cov.report(rep, lit, 0), 'C arguments    : 1/2 (50.000%) named, rest a<N>/arg<N>\n'
                         'Total          : 97.561% (weighted: WEIGHTS in tools/coverage.py)\n')
        rep.update(undecoded=10, decoded=90, regions=[(10, 0, 10)], raw_data={'bytes': 2, 'largest': [('table', 2)]})
        text = cov.report(rep, lit, 1)
        for part in ('ROM size', 'Decoded bytes  : 90/100', "Incbin'd       : 10 bytes", 'Raw data       : 2', 'table 2',
                     '0x08000000-0x0800000A'):
            self.assertIn(part, text)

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
    def test_lift_base_region(self):
        import lift
        lines = ['a', '.ifdef REGION_JP', 'b', '.if X', 'c', '.endif', '.else', 'd', '.endif',
                 '.ifndef REGION_JP', 'e', '.endif', '.if Y', 'f', '.else', 'g', '.endif']
        self.assertEqual(lift.base_region(lines), ['a', 'd', 'e', '.if Y', 'f', '.else', 'g', '.endif'])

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

    def test_stack_params(self):
        import lift
        # 20 + 12 pushed, 36 of frame: [sp, #68..76] are arguments 5..7
        f = ("F:\n    push {r4, r5, r6, r7, lr}\n    mov r7, sl\n    push {r5, r6, r7}\n    sub sp, #36\n"
             "    str r1, [sp, #4]\n    ldr r1, [sp, #68]\n    ldr r4, [sp, #76]\n    pop {r4}\n")
        self.assertEqual(lift.stack_params(f), 7)
        self.assertEqual(lift.stack_params("F:\n    push {lr}\n    sub sp, #8\n    ldr r0, [sp, #4]\n    pop {r0}\n"), 0)

    def test_m2c_fixups(self):
        import lift
        c = "s32 f(void) {\n    void *x;\n    x = &Block + 0x10;\n    return *(sp + 4);\n}\n"
        out = lift.m2c_fixups(c, '8')
        self.assertIn('u8 sp[8];', out)
        self.assertIn('((u8 *)&Block) + 0x10', out)
        self.assertIn('u8 *x;', out)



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


class TestLeverFamilies(unittest.TestCase):
    """One small C function per lever family; each rewrite must keep the meaning."""
    SYMS = ((0x02000000, 'SaveData'), (0x02019F00, 'EffectContext'), (0x02020000, 'PlayerDuelData'),
            (0x0202B000, 'TimedDuelScreen'))

    def setUp(self):
        from unittest import mock
        names = frozenset(n for _, n in self.SYMS)
        for name, value in (('_symbols', lambda: self.SYMS), ('_symbol_names', lambda: names)):
            p = mock.patch.object(levers, name, value)
            p.start()
            self.addCleanup(p.stop)

    def run_family(self, family, src):
        return family(*levers._body(src))

    def test_split_base(self):
        # effectDiscardOnBattleDamage: matches with the access on an alias of EffectContext
        src = ('s32 EffectDiscardOnBattleDamage(u8 *a0) {\n    s32 v0;\n'
               '    if (((u8 *)&EffectContext)[1990] != 128) {\n        v0 = 0;\n    } else {\n'
               '        F_08026ADC(1 - ((u32)(*a0 << 31) >> 31), 1, 1);\n        v0 = 10;\n    }\n    return v0;\n}\n')
        v = self.run_family(levers.split_base, src)
        self.assertTrue(any('extern u8 EffectContext__u8[] asm("EffectContext");' in x
                            and 'if (EffectContext__u8[1990] != 128)' in x for x in v))
        # getWrittenExamHighScore: a scaled index term stays in its place
        src = ('s32 G(void) {\n    u32 v2;\n    s32 v1;\n    v1 = 0;\n    v2 = 0;\n    do {\n'
               '        if (*(u8 *)((u32)&SaveData + 24132 + (v2 << 2)) << 30 < 0) v1 = v1 + 1;\n'
               '        v2 = v2 + 1;\n    } while (v2 <= 99);\n    return v1;\n}\n')
        v = self.run_family(levers.split_base, src)
        self.assertTrue(any('SaveData__u8[24132 + (v2 << 2)] << 30' in x for x in v))
        # wider element: the index is divided by the element size
        src = 'void G(u32 i) {\n    *(u16 *)((u32)&SaveData + 8 + i * 4) = 1;\n}\n'
        self.assertTrue(any('SaveData__u16[4 + (i * 2)] = 1' in x
                            for x in self.run_family(levers.split_base, src)))
        # conditionCut4078: a per-player stride becomes an array of padded structs
        src = ('s32 C(u8 *a0) {\n    if (*(u8 *)(((u32)(*a0 << 31) >> 31) * 11016 + (u32)&PlayerDuelData'
               ' + (11016 - 99)) << 29 < 0) {\n        return 0;\n    }\n    return 1;\n}\n')
        v = self.run_family(levers.split_base, src)
        self.assertTrue(any('struct PlayerDuelData__s10917_11016 { u8 pad[10917]; u8 f; u8 pad2[98]; };' in x
                            and 'PlayerDuelData__s10917_11016[((u32)(*a0 << 31) >> 31)].f << 29' in x for x in v))
        # _F_080E6AF4: a pointer walk in step with a counter from 0 becomes an index
        src = ('void F(void) {\n    u16 *v0;\n    u32 v1;\n    v1 = 0;\n'
               '    v0 = (u16 *)((u32)&SaveData + 23304);\n    do {\n        *v0 = 0;\n'
               '        v0 = v0 + 1;\n        v1 = v1 + 1;\n    } while (v1 <= 11);\n    G();\n}\n')
        v = self.run_family(levers.split_base, src)
        self.assertTrue(any('SaveData__u16[11652 + v1] = 0;' in x and 'v0 = v0 + 1' not in x for x in v))
        # the walk is left alone when the counter steps before the use
        bad = src.replace('        *v0 = 0;\n        v0 = v0 + 1;\n        v1 = v1 + 1;\n',
                          '        v1 = v1 + 1;\n        *v0 = 0;\n        v0 = v0 + 1;\n')
        self.assertFalse(any('+ v1]' in x for x in self.run_family(levers.split_base, bad)))
        # a symbol the build does not know (a gba.h macro, say) is not aliased
        self.assertEqual(self.run_family(levers.split_base, 'void F(void) {\n    ((u16 *)&VRAM)[3] = 0;\n}\n'), [])

    def test_int_to_sym(self):
        src = ('void F(void) {\n    *(s16 *)0x0202B01E = 0;\n'
               '    G(M2C_FIELD((void *)0x0202B000, u8 *, 0x17));\n    *(void **)0x02000004 = 0;\n}\n')
        v = self.run_family(levers.int_to_sym, src)
        self.assertTrue(any('TimedDuelScreen__s16[15] = 0;' in x for x in v))
        self.assertTrue(any('*(s16 *)(TimedDuelScreen__u8 + 30) = 0;' in x
                            and 'extern u8 TimedDuelScreen__u8[] asm("TimedDuelScreen");' in x for x in v))
        self.assertTrue(any('G(TimedDuelScreen__u8[23])' in x for x in v))
        self.assertTrue(any('SaveData__vp[1] = 0;' in x for x in v))

    def test_unsink_join(self):
        src = ('s32 F(s32 c) {\n    s32 v0;\n    if (c) {\n        g();\n        v0 = DuelFieldState.unk_E;\n'
               '    } else {\n        v0 = 0;\n    }\n    REG_BG0HOFS = v0;\n    return 1;\n}\n')
        v = self.run_family(levers.unsink_join, src)
        self.assertIn('        v0 = DuelFieldState.unk_E;\n        REG_BG0HOFS = v0;\n    } else {\n'
                      '        v0 = 0;\n        REG_BG0HOFS = v0;\n    }\n    return 1;', v[0])
        self.assertTrue(any('REG_BG0HOFS = DuelFieldState.unk_E;\n    } else {\n        REG_BG0HOFS = 0;' in x for x in v))
        # a narrow v converts the value: the conversion stays
        self.assertTrue(any('x = (u8)(y + 1)' in x for x in self.run_family(levers.unsink_join, src.replace(
            's32 v0;', 'u8 v0;').replace('DuelFieldState.unk_E', 'y + 1').replace('REG_BG0HOFS = v0', 'x = v0'))))
        # v still read later: only the plain move
        later = src.replace('return 1;', 'return v0;')
        self.assertEqual(len(self.run_family(levers.unsink_join, later)), 1)

    def test_void_ret(self):
        from unittest import mock
        src = 's32 F(u8 a) {\n    G(a);\n    if (a) return a + 1;\n    return H();\n}\n'
        with mock.patch.object(levers, '_return_unused', lambda name: True):
            v = self.run_family(levers.void_ret, src)
        self.assertEqual(v, ['void F(u8 a) {\n    G(a);\n    if (a) return;\n    { H(); return; }\n}\n'])
        with mock.patch.object(levers, '_return_unused', lambda name: False):
            self.assertEqual(self.run_family(levers.void_ret, src), [])
        # a caller that reads r0 after the call keeps the value
        self.assertFalse(levers._r0_dead_after(['\tmov\tr8, r0'], 0))
        self.assertFalse(levers._r0_dead_after(['    adds r0, #1'], 0))
        self.assertFalse(levers._r0_dead_after(['    pop {r4, pc}'], 0))
        self.assertTrue(levers._r0_dead_after(['.L_x:', '    ldrh r3, [r4, #24]', '    lsl\tr0, r3, #22'], 0))
        self.assertTrue(levers._r0_dead_after(['    movs r0, #1'], 0))

    def test_switch_chain(self):
        src = ('s32 F(s32 v) {\n    if (v == 0) {\n        A();\n    } else {\n        if (v == 1) {\n'
               '            B();\n        }\n    }\n    return 0;\n}\n')
        v = self.run_family(levers.switch_chain, src)
        self.assertTrue(any('switch (v) {\ncase 0: {\n        A();\n    } break;\ncase 1: {' in x for x in v))
        back = ('s32 F(s32 v) {\n    switch (v) {\n    case 2:\n    case 3:\n        h();\n        return 4;\n'
                '    case 5:\n        k();\n        break;\n    default:\n        j();\n    }\n    return 0;\n}\n')
        v = self.run_family(levers.switch_chain, back)
        self.assertTrue(any('if (v == 2 || v == 3) {' in x and '} else if (v == 5) {' in x and 'break' not in x
                            for x in v))
        # a fallthrough or an inner break is never rewritten
        fall = back.replace('        return 4;\n', '        if (x) return 4;\n')
        self.assertEqual(self.run_family(levers.switch_chain, fall), [])
        self.assertEqual(self.run_family(levers.switch_chain, src.replace('A();', 'break;')), [])

    def test_cross_jump_block(self):
        src = 's32 F(s32 v) {\n    if (v) {\n        A();\n        g(1);\n    } else {\n        g(1);\n    }\n}\n'
        v = self.run_family(levers.cross_jump_block, src)
        self.assertIn('        g(1); asm("");\n    } else {', v[0])
        self.assertIn('    } else {\n        g(1); asm("");\n', v[1])
        ret = src.replace('g(1);', 'return 1;')
        self.assertIn('asm(""); return 1;', self.run_family(levers.cross_jump_block, ret)[0])

    def test_match_trick(self):
        src = 's32 F(s32 a) {\n    u16 v;\n    u8 *p;\n    v = a + 1;\n    p = 0;\n    return v;\n}\n'
        self.assertEqual(self.run_family(levers.match_trick, src),
                         ['s32 F(s32 a) {\n    u16 v;\n    u8 *p;\n    v = a + 1;\n    { v++; v--; }\n    p = 0;\n'
                          '    return v;\n}\n'])

    def test_narrow_args(self):
        src = 's32 F(s16 a, s8 b) {\n    G(a, 1);\n    if (b != -1) return 1;\n    return 0;\n}\n'
        v = self.run_family(levers.narrow_args, src)
        self.assertTrue(any('G(Self_s16(a), 1);' in x and levers.SELF_S16 in x for x in v))
        self.assertTrue(any('if ((b << 24) != ((s8)(-1) << 24)) return 1;' in x for x in v))
        # not where precedence would change: a + b == 3
        self.assertFalse(any('<<' in x for x in self.run_family(levers.narrow_args,
                                                                 src.replace('b != -1', 'a + b != -1'))))
        # the helper prepended stays out of the way of _body
        self.assertEqual(levers._body(v[0])[0].strip().splitlines()[-1], 's32 F(s16 a, s8 b) {')

    def test_commute(self):
        src = 's32 F(s32 i, s32 s) {\n    return T[i * 2 + s * 4] + x * y / z;\n}\n'
        v = self.run_family(levers.commute, src)
        self.assertTrue(any('T[s * 4 + i * 2]' in x for x in v))
        self.assertTrue(any('T[2 * i + s * 4]' in x for x in v))
        self.assertTrue(any('y * x / z' in x for x in v))
        # never across a tighter neighbour or a cast, a member or a call
        for bad in ('a / b * c', '(u8)a * b', 's.a * b', 'f(a) * b', 'a * b[1]', '~a * b', '*a * b', 'a - b * c'):
            vs = self.run_family(levers.commute, 's32 F(void) {\n    return %s;\n}\n' % bad)
            self.assertFalse(any(x.split('return ')[1].startswith(('b / a', '(u8)b', 's.b', 'b * a[', '~b', '*b'))
                                 for x in vs), bad)
        self.assertEqual(self.run_family(levers.commute, 's32 F(void) {\n    return a - b * c + d;\n}\n'),
                         ['s32 F(void) {\n    return a - c * b + d;\n}\n'])     # never `a - d + b * c`

    def test_negate_else(self):
        src = 's32 F(s32 a, s32 b) {\n    if (a < b) {\n        A();\n    } else {\n        B();\n    }\n}\n'
        self.assertEqual(self.run_family(levers.negate_else, src)[0],
                         's32 F(s32 a, s32 b) {\n    if (a >= b) {\n        B();\n    } else {\n        A();\n    }\n}\n')
        self.assertEqual(levers._negate('a == b && c'), '!(a == b && c)')
        self.assertEqual(levers._negate('x & 4'), '!(x & 4)')
        self.assertEqual(levers._negate('a + 1 != b << 2'), 'a + 1 == b << 2')
        self.assertEqual(levers._negate('a < b == c'), '!(a < b == c)')
        self.assertEqual(levers._negate('!(f(x))'), '(f(x))')

    def test_stmt_order(self):
        src = ('void F(s32 a, u8 *p) {\n    s32 x;\n    s32 y;\n    x = a + 1;\n    y = 2;\n    *p = 1;\n'
               '    p[1] = 2;\n    G(x);\n    y = x;\n}\n')
        v = self.run_family(levers.stmt_order, src)
        self.assertEqual(len(v), 2)
        self.assertIn('    y = 2;\n    x = a + 1;\n', v[0])      # independent locals
        self.assertIn('    *p = 1;\n    y = 2;\n', v[1])          # one memory access and a local
        # never two memory accesses, a call, or a shared variable
        for x in v:
            self.assertIn('*p = 1;\n    p[1] = 2;\n    G(x);\n    y = x;', x.replace('    y = 2;\n', '', 1)
                          if x is v[1] else x)

    def test_cmp_swap(self):
        src = 's32 F(s32 a, s32 b) {\n    if (a + 1 < b && c == (d & 2)) return 1;\n    while (x & 1 == y) {}\n}\n'
        v = self.run_family(levers.cmp_swap, src)
        self.assertTrue(any('if (b > a + 1 && c == (d & 2))' in x for x in v))
        self.assertTrue(any('if (a + 1 < b && (d & 2) == c)' in x for x in v))
        self.assertFalse(any('while (x & y == 1)' in x or 'y ==' in x for x in v))

    def test_ternary(self):
        src = 's32 F(s32 c) {\n    s32 x;\n    x = c > 1 ? f(c) : 2;\n    return x;\n}\n'
        v = self.run_family(levers.ternary, src)
        self.assertEqual(v, ['s32 F(s32 c) {\n    s32 x;\n    if (c > 1) {\n        x = f(c);\n    } else {\n'
                             '        x = 2;\n    }\n    return x;\n}\n'])
        self.assertIn('x = (c > 1) ? (f(c)) : (2);', self.run_family(levers.ternary, v[0])[0])
        self.assertEqual(self.run_family(levers.ternary, src.replace('x = c', 'x = a ? b : c')), [])

    def test_logic_order(self):
        src = 's32 F(s32 a, u8 *p) {\n    if (a != 255 && b > 26) return 1;\n    if (p && p[1]) return 2;\n' \
              '    if (f() || a) return 3;\n    if (REG_VCOUNT && a) return 4;\n}\n'
        v = self.run_family(levers.logic_order, src)
        self.assertEqual(len(v), 1)
        self.assertIn('if (b > 26 && a != 255)', v[0])

    def test_fair_cap(self):
        src = ('s32 F(s32 a, s32 b, s32 c, s32 d) {\n    s32 v;\n    v = a + b + c + d + a * b + c * d;\n'
               '    if (a < b) {\n        G();\n    } else {\n        H();\n    }\n    return v;\n}\n')
        lab = levers.labelled_variants(src, cap=6)
        self.assertEqual(len(lab), 6)
        self.assertEqual(len({f for f, _ in lab}), 6)       # six families, one variant each
        self.assertEqual(levers.variants(src, cap=6), [x for _, x in lab])

    def test_loop_macro(self):
        src = 'void f(s32 a) {\n    s32 x;\n    x = a;\n    if (x)\n        g(x);\n    return;\n}\n'
        v = self.run_family(levers.loop_macro, src)
        self.assertEqual(2, len(v))
        self.assertTrue(any('do { x = a; } while (0);' in s for s in v))
        self.assertTrue(any('do { g(x); } while (0);' in s for s in v))

    def test_pass_param(self):
        src = 's32 F(struct CardEffectArgs *args) {\n    if (args->event == 2) return G(args);\n    return 0;\n}\n'
        v = self.run_family(levers.pass_param, src)
        self.assertTrue(any('F(struct CardEffectArgs *args, u16 target)' in x and 'G(args, target)' in x for x in v))

    def test_condition_levers(self):
        src = 's32 F(s32 a, s32 b) {\n    if (a == 1 && b > 2) {\n        return 1;\n    }\n    return 0;\n}\n'
        self.assertTrue(any('||' in x and 'return 0;' in x for x in self.run_family(levers.early_returns, src)))
        self.assertTrue(any('(u32)' in x or '2u' in x.lower() for x in self.run_family(levers.compare_sign, src)))


class TestIdioms(unittest.TestCase):
    """Drafts of matched functions, rewritten to the fields their C uses."""

    def rewrite(self, body, params='u8 *a0, u16 a1', head=''):
        from gxda import idioms
        return idioms.rewrite(f'{head}s32 F({params}) {{\n{body}\n}}\n')

    def test_args_fields(self):
        v = self.rewrite('    if (8 & a0[2]) return (u32)(*a0 << 31) >> 31;\n    return 1 - ((u32)(*a0 << 31) >> 31);')
        self.assertIn('if (args->negated) return args->player;', v[0])
        self.assertIn('return OPPONENT(args->player);', v[0])

    def test_location_card(self):
        at = '(a1 & 127) * 80 + ((u32)((128 & a1) << 16) >> 23) * 11016 + (u32)&Duelist'
        v = self.rewrite(f'    return (127 & (u32)(((s32 *)({at}))[12] << 12) >> 24) == 0 && *(u8 *)({at} + 51) << 27 < 0;')
        self.assertIn('return LOCATION_SLOT(LOCATION_CARD(target).zone) == 0 && LOCATION_CARD(target).face_up != 0;', v[0])

    def test_field_across_words(self):
        head = 'struct Elem0 { u8 _pad0[27]; u8 field_27; u8 field_28; u8 _pad1[10987]; };\n'
        v = self.rewrite('    struct Elem0 *p0;\n    p0 = (struct Elem0 *)&Duelist;\n'
                         '    return (63 & p0[(u32)(*a0 << 31) >> 31].field_28) << 1 | (u32)p0[(u32)(*a0 << 31) >> 31].field_27 >> 7;',
                         head=head)
        self.assertIn('return Duelist[args->player].hand_count;', v[0])

    def test_switch_from_comparisons(self):
        from gxda import idioms
        body = '\nif (x <= 5) {\nif (x == 3) {\nreturn 1;\n}\nif (x == 5) {\nreturn 1;\n}\nreturn 0;\n}\nif (x == 9) {\nreturn 1;\n}\nreturn 0;\n'
        self.assertEqual(idioms._switches(body).split(),
                         'switch (x) { case 3: case 5: case 9: return 1; } return 0;'.split())

    def test_prune_includes(self):
        from gxda import idioms
        head = '#include "game/card.h"\n#include "structs/DuelField.h"\n'
        self.assertEqual(idioms.prune_includes(head + '\nif (x == TYPE_INSECT) y();\n'),
                         '#include "game/card.h"\n\nif (x == TYPE_INSECT) y();\n')

    def test_unknown_stays(self):
        self.assertEqual(self.rewrite('    return G(a1);'), [])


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


class TestAsmFmt(unittest.TestCase):
    def test_format(self):
        import asmfmt
        src = ('.thumb\nF_X: @ c\n  push {r4, lr}\n    ldr r0, =Y   @ keep  \n\tmovs\tr1, #1\n'
               '        .word 0x1\n    rgb  1, 2, 3\n    .sjis "a  b"\n    nop\n\n\n')
        out = asmfmt.format_text(src, {'rgb'})
        self.assertEqual(out, '.thumb\nF_X: @ c\n    push\t{r4, lr}\n    ldr\tr0, =Y   @ keep\n'
                              '    movs\tr1, #1\n    .word 0x1\n    rgb 1, 2, 3\n    .sjis "a  b"\n    nop\n')
        self.assertEqual(asmfmt.format_text(out, {'rgb'}), out)


class TestCClean(unittest.TestCase):
    def test_clean(self):
        from gxda import cclean
        src = ('/* machine draft (m2c) for x, tried by autopilot */\n#ifndef M2C_DEFINES\n#define M2C_DEFINES\n'
               'typedef s32 M2C_UNK;\nextern s32 X__s32[] asm("X");\n#define M2C_FIELD(a, b, c) (0)\n#endif\n'
               'M2C_UNK f(M2C_UNK16 a) { return M2C_FIELD(g(a, 1), u8 *, 0x10); }\n'
               '/* identical to F_1 (matched), with its names changed by decompdecomp */\n')
        self.assertEqual(cclean.clean(src),
                         'extern s32 X__s32[] asm("X");\n'
                         's32 f(s16 a) { return (*(u8 *)((s8 *)(g(a, 1)) + (0x10))); }\n/* same code as F_1 */\n')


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

    def test_array_element_beats_placeholder(self):
        import name_literals as nl
        vals = {'Blk': 0x02000000}
        names = {0x02000000: 'Blk', 0x02000140: 'UnkRam_02000140'}
        offs = {'Blk': {0x40: 'Blk_unk_40'}}
        lines = ['    ldr r1, =Blk', '    ldr r0, =0x140', '    add r0, r1, r0']   # element 1 of Blk[2]
        self.assertEqual(nl.field_offsets(lines, names, vals, offs, {'Blk': ('BLK_SIZE', 0x100, 2)}),
                         [(1, 'BLK_SIZE + Blk_unk_40')])
        self.assertEqual(nl.field_offsets(lines, names, vals, offs), [(1, 'UnkRam_02000140 - Blk')])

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
    # fixed groups, so the tests do not follow edits to lift.FLAG_GROUPS
    GROUPS = [('-O2', '-O1', '-O0', '-O3'), ('-fno-common',), ('-g',), ('-fforce-addr',), ('-fno-gcse',)]

    def test_combines_groups(self):
        import lift
        want = {'-O1', '-g', '-fno-gcse'}
        self.assertEqual(lift.flag_climb(lambda f: len(want ^ set(f)), self.GROUPS), (0, ['-O1', '-g', '-fno-gcse']))

    def test_pair_across_a_plateau(self):
        import lift
        # neither flag alone changes anything; together they match
        ev = lambda f: 0 if {'-g', '-fforce-addr'} <= set(f) and '-O2' in f else 5
        self.assertEqual(lift.flag_climb(ev, self.GROUPS), (0, ['-O2', '-g', '-fforce-addr']))


class TestArchetypes(unittest.TestCase):
    def test_registry(self):
        a = archetypes.Archetypes()
        sizes = {k: len(a.real_members(k)) for k in a.keys()}
        self.assertEqual((sizes['elemental_hero'], sizes['gravekeepers'], sizes['roid']), (8, 7, 8))
        valkyrion = next(c['ordinal'] for c in a.cards if c['name'] == 'Valkyrion the Magna Warrior')
        self.assertNotIn(valkyrion, a.members('magnet_warrior'))
        # the comparisons of CanTargetGravekeepersCannonholder and CanTargetNinjitsuArtOfDecoy
        self.assertEqual(a.case_lists()['gravekeepers_cannonholder_tribute'], [*range(5509, 5516), 5517])
        self.assertEqual(a.case_lists()['ninja'], [4475, 5816, 5817, 5972, 6111, 6334])

    def test_rejects_bad_rules(self):
        for entry in ({'name': 'Nnija'}, {'name': 'Ninja', 'include': ['no_such_card']},
                      {'name': 'Ninja', 'include': ['white_ninja']}, {'name': 'Ninja', 'exclude': ['kuriboh']},
                      {'name': 'Ninja', 'excludes': []}):
            with self.assertRaises(ValueError):
                archetypes.Archetypes(registry={'archetypes': {'ninja': entry}})

    def test_explicit_card_list(self):
        self.assertEqual(archetypes.Archetypes().case_lists()['gate_guardian_material'], [4377, 4378, 4379])
        with self.assertRaises(ValueError):
            archetypes.Archetypes(registry={'archetypes': {}, 'case_lists': {'x': {'cards': ['no_such_card']}}})

    def test_same_name_list(self):
        a = archetypes.Archetypes()
        name = {c['ordinal']: c['name'] for c in a.cards}
        self.assertEqual([name[o] for o in a.case_lists()['named_harpie_lady']],
                         ['Harpie Lady', 'Cyber Harpie Lady', 'Harpie Lady 1', 'Harpie Lady 2', 'Harpie Lady 3'])
        with self.assertRaises(ValueError):
            archetypes.Archetypes(registry={'archetypes': {}, 'case_lists': {'x': {'same_name': 'kuriboh'}}})


class TestCardTraits(unittest.TestCase):
    @unittest.skipUnless(os.path.exists(paths.ROM_PATH), 'needs the original ROM')
    def test_reexport_keeps_traits(self):
        from gxda import rom_predicates
        every = cards.load()
        with open(card_tables.CUT_JSON, encoding='utf-8') as f:
            cut = json.load(f)
        want = {c['ordinal']: c.get('traits') for c in every + cut}
        kept = rom_predicates.kept_traits(every + cut)
        self.assertTrue(kept)
        cut = rom_predicates.attach_traits(every, cut)
        rom_predicates.restore_traits(every + cut, kept)
        self.assertEqual({c['ordinal']: c.get('traits') for c in every + cut}, want)

    def test_handler_from_trait(self):
        plain = {'ordinal': 1, 'traits': {'burn': 500}}
        self.assertEqual(card_tables.effect_of(plain), {'handler': 'EffectBurn'})
        own = {'ordinal': 1, 'traits': {'burn': 500}, 'effect': {'handler': 'EffectStealthBird'}}
        self.assertEqual(card_tables.effect_of(own)['handler'], 'EffectStealthBird')
        self.assertIsNone(card_tables.effect_of({'ordinal': 1}))
        for effect, left in (('EffectBurn', None), ({'handler': 'EffectBurn', 'flags': 4}, {'flags': 4}),
                             ('EffectStealthBird', 'EffectStealthBird')):
            card = {**plain, 'effect': effect}
            card_tables.drop_trait_handler(card)
            self.assertEqual(card.get('effect'), left)


@unittest.skipUnless(os.path.exists(paths.ROM_PATH), 'needs the original ROM')
class TestRegionObjects(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.put('src/asm/func/plain.S', 'Plain:\n    bx lr\n')
        self.put('src/c/plain.c', '#include "plain.h"\n')
        self.put('src/include/plain.h', '#include "plain.h"\n')

    def put(self, path, text):
        path = os.path.join(self.tmp.name, path)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, 'w') as f:
            f.write(text)

    def overrides(self, region, *objects):
        return regions.overrides(region, ['func/plain', 'c/plain', *objects], self.tmp.name)

    def test_shared_source_mentions_the_region(self):
        self.put('src/asm/func/a.S', '.ifdef REGION_JP\n.endif\n')
        self.put('src/c/b.c', '#include "outer.h"\n')
        self.put('src/include/outer.h', '#include "inner.h"\n')
        self.put('tmp/generated/include/inner.h', '#ifdef REGION_JP\n#endif\n')
        self.put('tmp/generated/c_src/c.c', '#if defined(REGION_JP)\n#endif\n')
        objects = ('func/a', 'c/b', 'c/c')
        self.assertEqual(self.overrides('jp', *objects), list(objects))
        self.assertEqual(self.overrides('eu', *objects), [])
        self.assertEqual(self.overrides('us', *objects), [])

    def test_region_has_a_source_of_its_own(self):
        self.put('src/asm/regions/jp/func/plain.S', '')
        self.put('tmp/generated/regions/jp/c_src/plain.c', '')
        self.assertEqual(self.overrides('jp'), ['func/plain', 'c/plain'])

    def test_region_has_a_binary_of_its_own(self):
        self.put('tmp/generated/regions/eu/art.bin', '')
        self.assertEqual(self.overrides('eu', 'art'), ['art'])
        self.assertEqual(self.overrides('jp', 'art'), [])


class TestRegionData(unittest.TestCase):
    def test_entry_fields_fall_back_to_the_base(self):
        entry = {'words': [1], 'words_jp': [2]}
        self.assertEqual(cdata.region_entry(entry, 'jp'), {'words': [2]})
        self.assertEqual(cdata.region_entry(entry, 'eu'), {'words': [1]})


class TestRelatedCards(unittest.TestCase):
    def test_extract_and_emit_round_trip(self):
        want = cards.load()
        cs = [{k: v for k, v in c.items() if k != 'related_cards'} for c in want]
        cut = card_tables.extract(cs)
        self.assertEqual([c.get('related_cards') for c in cs], [c.get('related_cards') for c in want])
        every = sorted(cs + cut, key=lambda c: c['ordinal'])
        tables = card_tables.related_tables(every, card_tables._names()[1])
        size = card_tables.RELATED_END - card_tables.RELATED
        self.assertEqual(b''.join(r for _, recs in tables for r in recs), rom.read(card_tables.RELATED, size))


class TestFusionMaterials(unittest.TestCase):
    def test_shapes(self):
        shape = lambda *fusion: card_tables.generic_fusion({'ordinal': 1, 'name': 'X', 'fusion': list(fusion)})
        warrior = {'race': 'Warrior'}
        self.assertIsNone(shape('a', 'b', 'c'))
        self.assertEqual(shape({'race': 'Beast-Warrior', 'count': 3}), ('one_kind', 'beast-warrior', 3))
        self.assertEqual(shape('a', warrior), ('card_and_kind', 'a', 'warrior'))
        for unknown in (('a', 'b', 'c', 'd'), ('a', 'b', warrior), (warrior, {'race': 'Dragon'}), (warrior,), ('a', warrior | {'count': 2}),
                        ({'race': 'Dragoon', 'count': 5},), ({'attribute': 'Dark', 'count': 2},), ({'race': 'Dragon', 'count': 8},)):
            with self.assertRaisesRegex(ValueError, '^X: the code has no case'):
                shape(*unknown)

    def test_kinds_survive_a_reexport(self):
        want = cards.load()
        cs = [{k: v for k, v in c.items() if k != 'fusion'} for c in want]
        card_tables.extract(cs)
        card_tables.restore_fusion_kinds(cs, want)
        self.assertEqual([c.get('fusion') for c in cs], [c.get('fusion') for c in want])


class MailRuleTest(unittest.TestCase):
    def test_rules(self):
        from format_pda_mails import rules
        mail = {'character': 'zane', 'room': 'harbor_harbor'}
        months = ['January', 'February']
        body = lambda arrives: ' '.join(rules([mail | {'arrives': arrives}], months).split('MAIL_RULES')[-1].replace('\\\n', '').split())
        self.assertEqual(body({'when': {'flag': 'a', 'met': ['jaden', 'syrus']}, 'only_if': {'rank_above': 3}, 'once': 'b'}),
                         'if (event == 0 && GetFlag(FLAG_A) == 1 && SaveData.characters[CHARACTER_JADEN].met && '
                         'SaveData.characters[CHARACTER_SYRUS].met && !GetFlag(FLAG_B)) { if (rank > 3) { event = 1; '
                         'TELL(0, CHARACTER_ZANE, ROOM_HARBOR_HARBOR); } SetFlag(FLAG_B); } #endif')
        window = body({'only_if': {'between': ['February', 3, 9]}, 'once': 'b', 'event': 'festival'})
        self.assertIn('if (date.month == 2 && date.day >= 3 && date.day <= 9) { event = EVENT_FESTIVAL;', window)
        self.assertIn('SetFlag(FLAG_B); } }', window)
        self.assertRaises(KeyError, body, {'when': {'moon': 'full'}, 'once': 'b'})


class PackConditionTest(unittest.TestCase):
    def test_new_pack_days(self):
        import format_enums
        packs = [{'condition': {'fourth_week_of': m}} for m in ('november', 'october')] + [{}, {'condition': 'always'}]
        self.assertEqual(format_enums.new_pack_days(packs, {}).split(' \\\n    ')[1:],
                         ['PLAN_DAY(23, FLAG_NEW_PACKS_OCTOBER_PLANNED) /* October 24 */',
                          'PLAN_DAY(51, FLAG_NEW_PACKS_NOVEMBER_PLANNED) /* November 21 */\n'])

    def test_sale_test(self):
        import format_enums
        flag = 'GetFlag(FLAG_{})'.format
        self.assertEqual(format_enums.sale_test({'flag': ['a', 'b']}), f'{flag("A")} && {flag("B")}')
        self.assertEqual(format_enums.sale_test({'any_flag': ['a', 'b']}), f'{flag("A")} || {flag("B")}')
        self.assertEqual(format_enums.sale_test({'puzzle': [1, 2], 'flag': 'a'}),
                         f'(SaveData.puzzles[1].won && SaveData.puzzles[2].won) || {flag("A")}')


class StructEquatesTest(unittest.TestCase):
    def test_missing_equates(self):
        import check_struct_equates as cse
        sources = {
            'src/asm/a.S': 'ldr r0, =Duelist_life_points\n'
                           'ldr r1, [r0, #Duelist_missing]\n',
        }
        self.assertEqual(
            cse.missing_equates(sources, {'Duelist'},
                                {'Duelist_life_points'}),
            [('src/asm/a.S', 2, 'Duelist_missing')])

    def test_comments_and_strings_are_ignored(self):
        import check_struct_equates as cse
        text = ('ldr r0, =Duelist_a @ Duelist_b\n'
                '/* Duelist_c\n   Duelist_d */\n'
                '.asciz "Duelist_e"\n'
                'ldr r1, =Duelist_f // Duelist_g\n')
        self.assertEqual(
            cse.missing_equates({'x.S': text}, {'Duelist'}, set()),
            [('x.S', 1, 'Duelist_a'), ('x.S', 5, 'Duelist_f')])


class FuncDiffTest(unittest.TestCase):
    def test_attribute_diffs(self):
        import funcdiff
        orig = bytes(range(32))
        rebuilt = bytearray(orig)
        rebuilt[12] ^= 0xFF
        rebuilt[13] ^= 0xFF
        rebuilt[20] ^= 0xFF
        symbols = [(0, 'first'), (10, 'second'), (18, 'third')]
        total, entries, unattributed = funcdiff.attribute_diffs(
            orig, bytes(rebuilt), symbols)
        self.assertEqual(total, 3)
        self.assertEqual(unattributed, 0)
        self.assertEqual([(e['name'], e['count'], e['offsets'])
                          for e in entries],
                         [('second', 2, [12, 13]),
                          ('third', 1, [20])])

    def test_shift_events(self):
        import funcdiff
        symbols = [(0x10, 'F_08000010'), (0x24, 'F_08000020'),
                   (0x30, 'F_08000030')]
        events = funcdiff.shift_events(symbols)
        self.assertEqual([(e[0], e[3], e[5]) for e in events],
                         [('F_08000020', 4, 'F_08000010'),
                          ('F_08000030', 0, 'F_08000020')])


class RegionFlagTest(unittest.TestCase):
    def test_c_tests_the_value(self):
        """REGION_<R> is 0 or 1 in C, so #ifdef and defined() are always true there."""
        bad = re.compile(r'(#\s*ifn?def\s+|defined\s*\(?\s*)REGION_')
        for top in ('src/c', 'src/include'):
            for folder, _, names in os.walk(os.path.join(paths.ROOT, top)):
                for name in names:
                    with open(os.path.join(folder, name), encoding='utf-8') as f:
                        self.assertIsNone(bad.search(f.read()), name)

    def test_c_is_c(self):
        """No instructions, bytes or chosen registers (AGENTS.md, "No assembly inside C")."""
        bad = re.compile(r'\bregister\b[^;]*\basm\s*\(|^[ \t]*asm\b(\s+volatile)?\s*\(', re.M)
        found = []
        for folder, _, names in os.walk(os.path.join(paths.ROOT, 'src/c')):
            for name in names:
                with open(os.path.join(folder, name), encoding='utf-8') as f:
                    if bad.search(f.read()):
                        found.append(name)
        self.assertEqual(sorted(found), [])



class TestDataValidation(unittest.TestCase):
    def test_committed_data_is_valid(self):
        self.assertEqual(validate_data.validate(), [])

    def test_event_metadata_cross_refs(self):
        load_jsonc = validate_data.jsonc.load_jsonc

        def load(path):
            data = load_jsonc(path)
            if path.endswith('event_labels.jsonc'):
                data = dict(data)
                data['2'] = 'bad_label'
            return data
        with unittest.mock.patch.object(validate_data.jsonc, 'load_jsonc', side_effect=load):
            errors = validate_data.validate()
        self.assertTrue(any('event_labels.jsonc' in e and 'named event' in e for e in errors))


if __name__ == '__main__':
    unittest.main(verbosity=2)
