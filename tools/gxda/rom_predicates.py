"""Deterministic evaluator for the pure card-list predicates in roms/us.gba.

The game's card-subtype/trait helper functions are hardcoded Thumb predicates
(comparison chains over ``card_number_to_id[card_number]`` and the packed
``card_stats`` word).  Rather than maintaining their card lists by hand, the
exporter runs the original ROM's own functions over every card number with a
small Thumb-1 interpreter and records the returned values in card.json.

Only the US release is supported for now (function addresses below are from the
US ROM).  The interpreter implements the small Thumb subset those predicates
use; an unsupported instruction raises instead of guessing.
"""

import os

from gxda import paths, rom

ROM_BASE = 0x08000000

# Bus addresses in roms/us.gba (US release).  Card data tables:
CARD_STATS = 0x08F243CC
CARD_NUMBER_TO_ID = 0x087A8624
CARD_TOTAL_NUMBER = 0x087A8620
DUELIST = 0x02022250
DUELIST_SIZE = 0x2B08

# Predicate entry points (symbol addresses in the US ROM).
PREDICATES = {
    'IsUnionMonster': 0x080DCE58,
    'CanFlipFaceDown': 0x080DCD44,
    'CanFlipFaceDownAtLocation': 0x08015C40,
    'IsOncePerTurnEffectMonster': 0x08015C78,
    'IsFlipEffectMonster': 0x080DCED4,
    'GetToonClass': 0x080DCDC0,
    'IsSpiritMonster': 0x080DCE18,
    'IsEffectMonster': 0x080DD1CC,
    'HasVariableAtkDef': 0x080DD8AC,
    'GetFusionMaterialCount': 0x080DD58C,
    'CannotBeSpecialSummoned': 0x080DD328,
    'CanBeNormalSummoned': 0x0806E634,
    'CanPlaceSpellCounter': 0x0800F8EC,
}

NUM_CARDS = 1200

# Traits that cannot be read back by running a predicate, so a re-export keeps the committed ones.
# no_own_summon_rule: CanSpecialSummonFromHand names the card only to refuse it, as it does any card it
# does not name; only the original's code shows the difference.
# The others stand in switches of the functions that use them, not of predicates.
KEPT_TRAITS = (
    'no_own_summon_rule', 'quick_effect', 'trap_monster', 'stays_on_field',
    'defense_after_attack', 'attacks_twice', 'targets_graveyard', 'destroys_spell_trap',
    'piercing_damage', 'burn', 'gain_lp')

# Every other trait is true or absent.
NUMBER_TRAITS = ('toon_class', 'spell_counter_limit', 'fusion_material_count', 'burn', 'gain_lp')


def _signed(value: int, bits: int) -> int:
    sign = 1 << (bits - 1)
    return (value ^ sign) - sign


class ThumbVM:
    """Minimal deterministic ARM7TDMI Thumb-1 interpreter for the predicates."""

    def __init__(self, data: bytes | None = None, ram: dict | None = None):
        self.rom = data if data is not None else rom.read(0, os.path.getsize(paths.ROM_PATH))
        self.ram = ram if ram is not None else {}
        self.reg = [0] * 16
        self.n = self.z = self.c = self.v = 0

    # -- memory ---------------------------------------------------------
    def read8(self, addr: int) -> int:
        addr &= 0xFFFFFFFF
        if ROM_BASE <= addr < ROM_BASE + len(self.rom):
            return self.rom[addr - ROM_BASE]
        if addr in self.ram:
            return self.ram[addr]
        raise MemoryError(f'unmapped read8 at 0x{addr:08X}')

    def read16(self, addr: int) -> int:
        return self.read8(addr) | (self.read8(addr + 1) << 8)

    def read32(self, addr: int) -> int:
        return (self.read8(addr) | (self.read8(addr + 1) << 8)
                | (self.read8(addr + 2) << 16) | (self.read8(addr + 3) << 24))

    def write8(self, addr: int, value: int) -> None:
        addr &= 0xFFFFFFFF
        if ROM_BASE <= addr < ROM_BASE + len(self.rom):
            raise MemoryError(f'write to ROM at 0x{addr:08X}')
        self.ram[addr] = value & 0xFF

    def write16(self, addr: int, value: int) -> None:
        self.write8(addr, value)
        self.write8(addr + 1, value >> 8)

    def write32(self, addr: int, value: int) -> None:
        for i in range(4):
            self.write8(addr + i, value >> (8 * i))

    # -- flags ----------------------------------------------------------
    def _nz(self, value: int) -> int:
        value &= 0xFFFFFFFF
        self.n = (value >> 31) & 1
        self.z = int(value == 0)
        return value

    def _add(self, a: int, b: int, carry: int = 0) -> int:
        a &= 0xFFFFFFFF
        b &= 0xFFFFFFFF
        full = a + b + carry
        res = full & 0xFFFFFFFF
        self._nz(res)
        self.c = int(full > 0xFFFFFFFF)
        self.v = int(((~(a ^ b) & (a ^ res)) >> 31) & 1)
        return res

    def _sub(self, a: int, b: int, borrow: int = 0) -> int:
        a &= 0xFFFFFFFF
        b &= 0xFFFFFFFF
        res = (a - b - borrow) & 0xFFFFFFFF
        self._nz(res)
        self.c = int(a >= b + borrow)
        self.v = int((((a ^ b) & (a ^ res)) >> 31) & 1)
        return res

    def _shift_flags(self, value: int, kind: str, amount: int) -> int:
        value &= 0xFFFFFFFF
        if amount == 0:
            return self._nz(value)
        if kind == 'lsl':
            if amount < 32:
                self.c = (value >> (32 - amount)) & 1
                res = (value << amount) & 0xFFFFFFFF
            elif amount == 32:
                self.c = value & 1
                res = 0
            else:
                self.c = 0
                res = 0
        elif kind == 'lsr':
            if amount < 32:
                self.c = (value >> (amount - 1)) & 1
                res = value >> amount
            elif amount == 32:
                self.c = (value >> 31) & 1
                res = 0
            else:
                self.c = 0
                res = 0
        elif kind == 'asr':
            signed = value - (1 << 32) if value & 0x80000000 else value
            if amount < 32:
                self.c = (signed >> (amount - 1)) & 1
                res = (signed >> amount) & 0xFFFFFFFF
            else:
                self.c = (value >> 31) & 1
                res = 0xFFFFFFFF if value & 0x80000000 else 0
        else:
            raise ValueError(kind)
        return self._nz(res)

    def _cond(self, cond: int) -> bool:
        return {
            0: self.z == 1, 1: self.z == 0, 2: self.c == 1, 3: self.c == 0,
            4: self.n == 1, 5: self.n == 0, 6: self.v == 1, 7: self.v == 0,
            8: self.c == 1 and self.z == 0, 9: self.c == 0 or self.z == 1,
            10: self.n == self.v, 11: self.n != self.v,
            12: self.z == 0 and self.n == self.v,
            13: self.z == 1 or self.n != self.v, 14: True,
        }[cond]

    # -- execution ------------------------------------------------------
    def run(self, addr: int, r0: int = 0, r1: int = 0, r2: int = 0, r3: int = 0,
            max_steps: int = 200000) -> int:
        self.reg = [0] * 16
        self.reg[0], self.reg[1], self.reg[2], self.reg[3] = (
            r0 & 0xFFFFFFFF, r1 & 0xFFFFFFFF, r2 & 0xFFFFFFFF, r3 & 0xFFFFFFFF)
        self.reg[13] = 0x03007F00
        self.reg[14] = 0
        self.n = self.z = self.c = self.v = 0
        pc = addr & ~1
        steps = 0
        while steps < max_steps:
            steps += 1
            if pc == 0:
                return self.reg[0]
            w = self.read16(pc)
            next_pc = pc + 2

            if w < 0x1800:                      # move shifted register
                op = w >> 11
                imm5 = (w >> 6) & 31
                rs = (w >> 3) & 7
                rd = w & 7
                self.reg[rd] = self._shift_flags(
                    self.reg[rs], ('lsl', 'lsr', 'asr')[op], imm5)
            elif w < 0x2000:                    # add/sub register or imm3
                sub = (w >> 9) & 1
                imm = (w >> 10) & 1
                rn = (w >> 6) & 7
                rs = (w >> 3) & 7
                rd = w & 7
                b = rn if imm else self.reg[rn]
                self.reg[rd] = (self._sub if sub else self._add)(self.reg[rs], b)
            elif w < 0x4000:                    # mov/cmp/add/sub immediate
                op = (w >> 11) & 3
                rd = (w >> 8) & 7
                imm = w & 0xFF
                if op == 0:
                    self.reg[rd] = self._nz(imm)
                elif op == 1:
                    self._sub(self.reg[rd], imm)
                elif op == 2:
                    self.reg[rd] = self._add(self.reg[rd], imm)
                else:
                    self.reg[rd] = self._sub(self.reg[rd], imm)
            elif w < 0x4400:                    # ALU operations
                op = (w >> 6) & 15
                rs = (w >> 3) & 7
                rd = w & 7
                a, b = self.reg[rd], self.reg[rs]
                if op == 0:
                    self.reg[rd] = self._nz(a & b)
                elif op == 1:
                    self.reg[rd] = self._nz(a ^ b)
                elif op in (2, 3, 4):
                    amt = b & 0xFF
                    self.reg[rd] = self._shift_flags(a, ('lsl', 'lsr', 'asr')[op - 2], amt)
                elif op == 5:
                    self.reg[rd] = self._add(a, b, self.c)
                elif op == 6:
                    self.reg[rd] = self._sub(a, b, 1 - self.c)
                elif op == 7:
                    amt = b & 0xFF
                    if amt == 0:
                        self.reg[rd] = self._nz(a)
                    else:
                        r = amt & 31
                        self.c = (a >> (r - 1)) & 1 if r else (a >> 31) & 1
                        self.reg[rd] = self._nz(((a >> r) | (a << (32 - r))) & 0xFFFFFFFF)
                elif op == 8:
                    self._nz(a & b)
                elif op == 9:
                    self.reg[rd] = self._sub(0, b)
                elif op == 10:
                    self._sub(a, b)
                elif op == 11:
                    self._add(a, b)
                elif op == 12:
                    self.reg[rd] = self._nz(a | b)
                elif op == 13:
                    self.reg[rd] = self._nz((a * b) & 0xFFFFFFFF)
                elif op == 14:
                    self.reg[rd] = self._nz(a & ~b)
                else:
                    self.reg[rd] = self._nz(~b)
            elif w < 0x4800:                    # high-register ops / bx
                op = (w >> 8) & 3
                rs = (w >> 3) & 0xF
                rd = (w & 7) | (((w >> 7) & 1) << 3)
                if op == 0:
                    self.reg[rd] = (self.reg[rd] + self.reg[rs]) & 0xFFFFFFFF
                elif op == 1:
                    self._sub(self.reg[rd], self.reg[rs])
                elif op == 2:
                    self.reg[rd] = self.reg[rs] & 0xFFFFFFFF
                else:
                    dest = self.reg[rs]
                    if dest == 0:
                        return self.reg[0]
                    pc = dest & ~1
                    continue
            elif w < 0x5000:                    # PC-relative load
                rd = (w >> 8) & 7
                base = (pc + 4) & ~3
                self.reg[rd] = self.read32(base + ((w & 0xFF) << 2))
            elif w < 0x6000:                    # load/store register offset
                op = (w >> 9) & 7
                rn = (w >> 3) & 7
                rd = w & 7
                addr = (self.reg[rn] + self.reg[rd]) & 0xFFFFFFFF
                self._ldst_reg(op, rd, addr)
            elif w < 0x8000:                    # load/store word/byte immediate
                imm5 = (w >> 6) & 31
                rn = (w >> 3) & 7
                rd = w & 7
                byte = bool(w & 0x1000)
                load = bool(w & 0x0800)
                addr = (self.reg[rn] + (imm5 if byte else imm5 * 4)) & 0xFFFFFFFF
                if load:
                    self.reg[rd] = self.read8(addr) if byte else self.read32(addr)
                elif byte:
                    self.write8(addr, self.reg[rd])
                else:
                    self.write32(addr, self.reg[rd])
            elif w < 0x9000:                    # load/store halfword immediate
                imm5 = (w >> 6) & 31
                rn = (w >> 3) & 7
                rd = w & 7
                load = bool(w & 0x0800)
                addr = (self.reg[rn] + imm5 * 2) & 0xFFFFFFFF
                if load:
                    self.reg[rd] = self.read16(addr)
                else:
                    self.write16(addr, self.reg[rd])
            elif w < 0xA000:                    # SP-relative load/store
                rd = (w >> 8) & 7
                addr = (self.reg[13] + ((w & 0xFF) << 2)) & 0xFFFFFFFF
                if w & 0x0800:
                    self.reg[rd] = self.read32(addr)
                else:
                    self.write32(addr, self.reg[rd])
            elif w < 0xB000:                    # ADR / ADD SP
                rd = (w >> 8) & 7
                if w & 0x0800:
                    self.reg[rd] = (self.reg[13] + ((w & 0xFF) << 2)) & 0xFFFFFFFF
                else:
                    self.reg[rd] = (((pc + 4) & ~3) + ((w & 0xFF) << 2)) & 0xFFFFFFFF
            elif w < 0xC000:                    # SP adjust / push / pop
                if (w & 0xFF00) == 0xB000:
                    imm = (w & 0x7F) << 2
                    self.reg[13] = (self.reg[13] - imm if w & 0x80 else self.reg[13] + imm) & 0xFFFFFFFF
                elif (w & 0xFE00) == 0xB400:
                    regs = [i for i in range(8) if w & (1 << i)]
                    if w & 0x100:
                        regs.append(14)
                    self.reg[13] = (self.reg[13] - 4 * len(regs)) & 0xFFFFFFFF
                    for i, r in enumerate(regs):
                        self.write32(self.reg[13] + 4 * i, self.reg[r])
                elif (w & 0xFE00) == 0xBC00:
                    regs = [i for i in range(8) if w & (1 << i)]
                    sp = self.reg[13]
                    for r in regs:
                        self.reg[r] = self.read32(sp)
                        sp += 4
                    if w & 0x100:
                        dest = self.read32(sp)
                        sp += 4
                        self.reg[13] = sp & 0xFFFFFFFF
                        if dest == 0:
                            return self.reg[0]
                        pc = dest & ~1
                        continue
                    self.reg[13] = sp & 0xFFFFFFFF
                else:
                    raise NotImplementedError(f'Thumb Thumb-13 0x{w:04X} at 0x{pc:08X}')
            elif w < 0xD000:                    # ldm/stm
                raise NotImplementedError(f'Thumb ldm/stm 0x{w:04X} at 0x{pc:08X}')
            elif w < 0xE000:                    # conditional branch
                cond = (w >> 8) & 0xF
                if cond < 14 and self._cond(cond):
                    off = _signed(w & 0xFF, 8) * 2
                    next_pc = pc + 4 + off
            elif w < 0xE800:                    # unconditional branch
                off = _signed(w & 0x7FF, 11) * 2
                next_pc = pc + 4 + off
            elif w < 0xF000:
                raise NotImplementedError(f'Thumb 0x{w:04X} at 0x{pc:08X}')
            elif w < 0xF800:                    # BL prefix + suffix
                w2 = self.read16(pc + 2)
                if (w2 & 0xF800) != 0xF800:
                    raise NotImplementedError(f'BL pair 0x{w:04X} 0x{w2:04X} at 0x{pc:08X}')
                off = ((w & 0x7FF) << 12) | ((w2 & 0x7FF) << 1)
                off = _signed(off, 23)
                self.reg[14] = (pc + 4) | 1
                next_pc = pc + 4 + off
            else:
                raise NotImplementedError(f'Thumb 0x{w:04X} at 0x{pc:08X}')
            pc = next_pc & 0xFFFFFFFF
        raise RuntimeError(f'predicate did not return within {max_steps} steps (pc=0x{pc:08X})')

    def _ldst_reg(self, op: int, rd: int, addr: int) -> None:
        table = {0: ('str', 4), 1: ('strh', 2), 2: ('strb', 1),
                 3: ('ldsb', 1), 4: ('ldr', 4), 5: ('ldrh', 2),
                 6: ('ldrb', 1), 7: ('ldsh', 2)}
        kind, size = table[op]
        if kind == 'str':
            self.write32(addr, self.reg[rd])
        elif kind == 'strh':
            self.write16(addr, self.reg[rd])
        elif kind == 'strb':
            self.write8(addr, self.reg[rd])
        elif kind == 'ldr':
            self.reg[rd] = self.read32(addr)
        elif kind == 'ldrh':
            self.reg[rd] = self.read16(addr)
        elif kind == 'ldrb':
            self.reg[rd] = self.read8(addr)
        elif kind == 'ldsb':
            self.reg[rd] = _signed(self.read8(addr), 8) & 0xFFFFFFFF
        else:
            self.reg[rd] = _signed(self.read16(addr), 16) & 0xFFFFFFFF


def evaluate(addr: int, r0: int = 0, data: bytes | None = None,
             ram: dict | None = None) -> int:
    """Run a predicate from roms/us.gba at bus address `addr` with r0."""
    vm = ThumbVM(data, ram)
    return vm.run(addr, r0)


def card_number_to_id(data: bytes | None = None) -> list[int]:
    if data is None:
        data = rom.read(0, os.path.getsize(paths.ROM_PATH))
    off = paths.off(CARD_NUMBER_TO_ID)
    return [int.from_bytes(data[off + 2 * i:off + 2 * i + 2], 'little')
            for i in range(NUM_CARDS + 1)]


def evaluate_cards(addr: int, data: bytes | None = None,
                   location: bool = False) -> list[int]:
    """Evaluate a predicate for card numbers 1..1200 (index 0 dummy)."""
    if data is None:
        data = rom.read(0, os.path.getsize(paths.ROM_PATH))
    out = [0]
    if not location:
        vm = ThumbVM(data)
        for card in range(1, NUM_CARDS + 1):
            out.append(vm.run(addr, card))
    else:
        for card in range(1, NUM_CARDS + 1):
            ram = {}
            base = DUELIST + 36
            ram[base] = card & 0xFF
            ram[base + 1] = (card >> 8) & 0xFF
            vm = ThumbVM(data, ram)
            out.append(vm.run(addr, 0))
    return out


# -- per-card data extraction ---------------------------------------------

# Pure ordinal-list predicates (switch on card_number_to_id[card]):
#   key: (subtype or trait name, is_trait)
PURE_PREDICATES = {
    'IsUnionMonster': ('union', False),
    'CanFlipFaceDown': ('can_flip_face_down', True),
    'IsFlipEffectMonster': ('flip', False),
    'GetToonClass': ('toon_class', True),
    'IsSpiritMonster': ('spirit', False),
    'IsEffectMonster': ('effect', False),
    'HasVariableAtkDef': ('variable_atk_def', True),
}

ORDINAL_MIN, ORDINAL_MAX = 4000, 6470
_FUSION_CARD_INDEX = 11          # Flame Swordsman (dense card index, Fusion)
_LOCATION_WRAPPERS = frozenset(('IsOncePerTurnEffectMonster', 'CanFlipFaceDownAtLocation',
                                'CanBeNormalSummoned', 'CanPlaceSpellCounter'))


def _set_prop(card: dict, name: str, value) -> None:
    if name in ('union', 'flip', 'toon', 'spirit', 'effect'):
        subs = set(card.get('subtypes', []))
        if value:
            subs.add(name)
        else:
            subs.discard(name)
        if subs:
            card['subtypes'] = sorted(subs)
        else:
            card.pop('subtypes', None)
    else:
        traits = card.get('traits', {})
        if value:
            traits[name] = value if name in NUMBER_TRAITS else True
        else:
            traits.pop(name, None)
        if traits:
            card['traits'] = traits
        else:
            card.pop('traits', None)


def _init_cut(cut_by, o):
    c = cut_by.get(o)
    if c is None:
        c = {'ordinal': o}
        cut_by[o] = c
    return c


def kept_traits(cards: list) -> dict:
    """{ordinal: {trait: value}} of the KEPT_TRAITS the cards have."""
    kept = {c['ordinal']: {k: v for k, v in c.get('traits', {}).items() if k in KEPT_TRAITS} for c in cards}
    return {o: traits for o, traits in kept.items() if traits}


def restore_traits(cards: list, kept: dict) -> None:
    by_ord = {c['ordinal']: c for c in cards}
    for o, traits in kept.items():
        for name, value in traits.items():
            _set_prop(by_ord[o], name, value)


def attach_traits(cards: list, cut: list) -> list:
    """Evaluate the original ROM's card predicates and write traits/subtypes
    onto card.json entries and cut_cards.json entries.

    Cards indexed by dense number 1..1200 get results from the real
    card_stats; accepted ordinals with no dense card (cut/unused card ids)
    are found by scanning the ordinal space with a patched lookup table and
    become cut_cards entries too.  Returns the cut list sorted by ordinal
    (new cut entries appended as needed)."""
    data = bytearray(rom.read(0, os.path.getsize(paths.ROM_PATH)))
    table_off = paths.off(CARD_NUMBER_TO_ID)
    stats_off = paths.off(CARD_STATS)
    card_by_ord = {c['ordinal']: c for c in cards}
    cut_by_ord = {c['ordinal']: c for c in cut}
    all_cut_before = set(cut_by_ord)

    for c in cards:
        c.pop('subtypes', None)
        c.pop('traits', None)
    for c in cut:
        c.pop('subtypes', None)
        c.pop('traits', None)

    vm = ThumbVM(data)
    for pname, (prop, is_trait) in PURE_PREDICATES.items():
        addr = PREDICATES[pname]
        # Existing cards: evaluate through the real dense card number.
        for i, c in enumerate(cards, 1):
            v = vm.run(addr, i)
            if v and not is_trait and prop == 'toon':
                _set_prop(c, prop, 1)
            elif is_trait:
                _set_prop(c, prop, v)
                if pname == 'GetToonClass' and v:
                    _set_prop(c, 'toon', 1)
            elif v:
                _set_prop(c, prop, 1)
        # Accepted ordinals not in card.json -> cut_cards (the switch lists
        # also test unused/cut ordinals such as 5583/5779/6181).
        for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
            if o in card_by_ord:
                continue
            data[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
            v = vm.run(addr, 1)
            if v:
                c = _init_cut(cut_by_ord, o)
                if is_trait:
                    _set_prop(c, prop, v)
                    if pname == 'GetToonClass':
                        _set_prop(c, 'toon', 1)
                else:
                    _set_prop(c, prop, 1)
        data[table_off + 2:table_off + 4] = (1).to_bytes(2, 'little')

    # Once-per-turn effect monster predicate takes a Duelist location byte.
    addr = PREDICATES['IsOncePerTurnEffectMonster']
    ram = {}
    loc_vm = ThumbVM(data, ram)
    for i, c in enumerate(cards, 1):
        ram[DUELIST + 36] = i & 0xFF
        ram[DUELIST + 37] = (i >> 8) & 0xFF
        if loc_vm.run(addr, 0):
            _set_prop(c, 'once_per_turn_effect', 1)
    ram[DUELIST + 36] = 1
    ram[DUELIST + 37] = 0
    for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
        if o in card_by_ord:
            continue
        data[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
        if loc_vm.run(addr, 0):
            _set_prop(_init_cut(cut_by_ord, o), 'once_per_turn_effect', 1)
    data[table_off + 2:table_off + 4] = (1).to_bytes(2, 'little')

    # Fusion material-count classifier: IsFusionMonster gate, then switch
    # counts 2 (default), 3, 5 (F.G.D.).
    addr = PREDICATES['GetFusionMaterialCount']
    for i, c in enumerate(cards, 1):
        v = vm.run(addr, i)
        if v:
            _set_prop(c, 'fusion_material_count', v)
    buf = bytearray(data)
    fusion_word = buf[stats_off + 4 * _FUSION_CARD_INDEX:stats_off + 4 * _FUSION_CARD_INDEX + 4]
    buf[stats_off + 4:stats_off + 8] = fusion_word
    vm2 = ThumbVM(buf)
    for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
        if o in card_by_ord:
            continue
        buf[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
        v = vm2.run(addr, 1)
        if v >= 3:
            _set_prop(_init_cut(cut_by_ord, o), 'fusion_material_count', v)

    # Summon restrictions.  Both are pure card-number lists, but they first
    # gate on the stat word/category and the Toon classifier.  Cut/unused
    # ordinals are tested with a synthetic Effect monster stat word.
    effect_word = next(
        bytes(data[stats_off + 4 * i:stats_off + 4 * i + 4])
        for i, c in enumerate(cards, 1)
        if c['stats'].get('category') == 'Effect')
    orig_stat1 = bytes(data[stats_off + 4:stats_off + 8])
    data[stats_off + 4:stats_off + 8] = effect_word

    addr = PREDICATES['CannotBeSpecialSummoned']
    for i, c in enumerate(cards, 1):
        if vm.run(addr, i):
            _set_prop(c, 'cannot_be_special_summoned', 1)
    for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
        if o in card_by_ord:
            continue
        data[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
        if vm.run(addr, 1):
            _set_prop(_init_cut(cut_by_ord, o), 'cannot_be_special_summoned', 1)
    data[table_off + 2:table_off + 4] = (1).to_bytes(2, 'little')

    # Location-based normal-summon predicate used by Conscription.
    addr = PREDICATES['CanBeNormalSummoned']
    for i, c in enumerate(cards, 1):
        ram[DUELIST + 36] = i & 0xFF
        ram[DUELIST + 37] = (i >> 8) & 0xFF
        if (not loc_vm.run(addr, 0)
                and c['stats'].get('category') not in ('Spell', 'Trap')):
            _set_prop(c, 'cannot_be_normal_summoned', 1)
    ram[DUELIST + 36] = 1
    ram[DUELIST + 37] = 0
    for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
        if o in card_by_ord:
            continue
        data[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
        if not loc_vm.run(addr, 0):
            _set_prop(_init_cut(cut_by_ord, o), 'cannot_be_normal_summoned', 1)
    data[table_off + 2:table_off + 4] = (1).to_bytes(2, 'little')
    data[stats_off + 4:stats_off + 8] = orig_stat1

    # Spell-counter placement helper: a stateful check of the DuelCard's
    # spell_counters byte and which listed cards accept counters (some with a
    # cap of 1 or 3, the rest unrestricted).
    addr = PREDICATES['CanPlaceSpellCounter']
    spell_ram = {DUELIST + 36: 1, DUELIST + 37: 0}
    spell_vm = ThumbVM(data, spell_ram)

    def classify_spell_counters():
        values = []
        for n in (0, 1, 3):
            spell_ram[DUELIST + 59] = n
            values.append(bool(spell_vm.run(addr, 0)))
        if not values[0]:
            return None
        if not values[1]:
            return 1
        if not values[2]:
            return 3
        return 0                    # unrestricted

    def set_spell_counter_trait(c, kind):
        if kind == 0:
            _set_prop(c, 'unlimited_spell_counters', 1)
        elif kind:
            _set_prop(c, 'spell_counter_limit', kind)

    for i, c in enumerate(cards, 1):
        spell_ram[DUELIST + 36] = i & 0xFF
        spell_ram[DUELIST + 37] = (i >> 8) & 0xFF
        set_spell_counter_trait(c, classify_spell_counters())
    spell_ram[DUELIST + 36] = 1
    spell_ram[DUELIST + 37] = 0
    for o in range(ORDINAL_MIN, ORDINAL_MAX + 1):
        if o in card_by_ord:
            continue
        data[table_off + 2:table_off + 4] = o.to_bytes(2, 'little')
        kind = classify_spell_counters()
        if kind is not None:
            set_spell_counter_trait(_init_cut(cut_by_ord, o), kind)
    data[table_off + 2:table_off + 4] = (1).to_bytes(2, 'little')

    return sorted(cut_by_ord.values(), key=lambda c: c['ordinal'])


def verify_traits(cards: list, cut: list) -> None:
    """Self-check that the evaluator reproduces the stored card traits."""
    data = rom.read(0, os.path.getsize(paths.ROM_PATH))

    def check_prop(card, key, value):
        if key in ('union', 'flip', 'toon', 'spirit', 'effect'):
            actual = key in card.get('subtypes', [])
            assert bool(value) == actual, (card.get('ordinal'), key, value, actual)
        else:
            actual = card.get('traits', {}).get(key, 0)
            assert actual == value, (card.get('ordinal'), key, value, actual)

    vm = ThumbVM(data)
    for pname, (prop, is_trait) in PURE_PREDICATES.items():
        addr = PREDICATES[pname]
        for i, card in enumerate(cards, 1):
            value = vm.run(addr, i)
            if pname == 'GetToonClass':
                check_prop(card, 'toon_class', value)
                check_prop(card, 'toon', bool(value))
            elif is_trait:
                check_prop(card, prop, value)
            else:
                check_prop(card, prop, bool(value))

    # Location-based predicates take a Duelist slot containing the card.
    ram = {}
    loc_vm = ThumbVM(data, ram)
    for pname, prop in (('IsOncePerTurnEffectMonster', 'once_per_turn_effect'),
                        ('CanBeNormalSummoned', 'cannot_be_normal_summoned')):
        addr = PREDICATES[pname]
        for i, card in enumerate(cards, 1):
            ram[DUELIST + 36] = i & 0xFF
            ram[DUELIST + 37] = (i >> 8) & 0xFF
            value = loc_vm.run(addr, 0)
            if pname == 'CanBeNormalSummoned':
                expected = bool(value == 0 and card['stats'].get('category')
                                not in ('Spell', 'Trap'))
            else:
                expected = bool(value)
            check_prop(card, prop, expected)

    for pname, prop in (('GetFusionMaterialCount', 'fusion_material_count'),
                        ('CannotBeSpecialSummoned', 'cannot_be_special_summoned')):
        addr = PREDICATES[pname]
        for i, card in enumerate(cards, 1):
            value = vm.run(addr, i)
            expected = value if pname == 'GetFusionMaterialCount' else bool(value)
            check_prop(card, prop, expected)

    addr = PREDICATES['CanPlaceSpellCounter']
    spell_ram = {DUELIST + 36: 1, DUELIST + 37: 0}
    spell_vm = ThumbVM(data, spell_ram)
    for i, card in enumerate(cards, 1):
        spell_ram[DUELIST + 36] = i & 0xFF
        spell_ram[DUELIST + 37] = (i >> 8) & 0xFF
        values = []
        for n in (0, 1, 3):
            spell_ram[DUELIST + 59] = n
            values.append(bool(spell_vm.run(addr, 0)))
        limit = 1 if values[0] and not values[1] else (
            3 if values[0] and not values[2] else 0)
        check_prop(card, 'spell_counter_limit', limit)
        check_prop(card, 'unlimited_spell_counters',
                   values[0] and values[1] and values[2])
