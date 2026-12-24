# RAM map

Names for RAM blocks, reviewed in batches; each entry records the evidence.
Addresses not identified yet are `UnkRam_<ADDR>` (generated section at the end
of const.inc, `tools/name_literals.py --placeholders`); approving a real name
replaces the placeholder everywhere.  For 0x0202B0C0 the user chose one shared
name (ScreenWork) over per-screen names.  Otherwise memory reused by several
screens gets one name per use (several `.equ` at the
same address); literals then take the name of the function's user.
Raw data: `python3 tools/ram_inventory.py` (writes tmp/ram_inventory.md / .json:
per base literal, the fields accessed from it with widths, readers and writers).
`python3 tools/name_literals.py --ram` writes literals equal to a const.inc name
with that name.

## Batch 1 (2026-10-15)

| Name | Address | Evidence |
|---|---|---|
| SaveData (formerly BaseMemoryAddr: it sits at the EWRAM base, but the code only uses it as the save data's base), SAVE_DATA_SIZE 0x6188 | 0x02000000 | `_F_080E6F38` copies 0x02000000..0x02006188 to SRAM 0x0E000000 |
| TextState | 0x02006190 | the glyph renderers `_F_080DEAA4`, `_F_080DFDC8` pick the font descriptor (10/12 px) from bit 1 of +8; formatTextProcessor, drawCardDescriptionPopup, createExamCardName, showPdaScreen set the flags at +8 / +0x10; +4 is a word set by 73 functions before printing |
| SysState | 0x03000040 | KeyHandling: REG_KEYINPUT held keys -> +0x146, newly pressed -> +0x148 (read by 103 functions), released -> +0x14A; frame-callback words at +0x1BC..+0x1E8 (e.g. `CopyDeckEditMap` stores CopyCardListMaps+1 at +0x1E4); shared flag bytes at +0x1F0..+0x22A |
| RoomState | 0x03001820 | used almost only by the room screen: eventWrittenExam, roomUiInit/Update, roomScriptExecutor, roomMenu*, showBedtimeThought, eventDormNotify |

## Batch 2 (2026-10-15)

| Name | Address | Evidence |
|---|---|---|
| DuelState | 0x02019F00 | cleared (0x650) by `_F_080061E8`; users: effectDispatchCondition/Execute, cardSpecificEffectDispatcher, processCardActions, stateMachineDuelScreen, startEffectCardList, initCardListScreen, the field animations (counter at +0xE); +0x24 word read by 69 functions |
| DuelFieldState | 0x02028160 | cleared (0x98) by `_F_0809A4B4`; the field loaders take the mat design from +8 (index into duel_field_designs / palettes) and the layout from bits of +3 |
| CardListScreen | 0x0200A2A0 | cleared (0x1908); BG map buffers at +0 / +0x880 (`CopyDeckEditMap` writes the deck_edit maps), screen state at +0x18xx (dorm byte +0x1903); users: cardSelectionScreenMainLoop, runDeckListCommands, cardSelectionOrDisplayHandler, loadCardDisplayToVram ... |
| CardListData | 0x0200BBB0 | cleared (0xE19C) by the same screens; the list buffer |
| ShopState | 0x0203B540 | named users all shop: shopGreetings, shopService, shopDialogueShow, cardShopDialogueOptions (the other users not checked) |

## Batch 3 (2026-10-15)

| Name | Address | Evidence |
|---|---|---|
| SoundDriver | 0x03000B48 | all 47 users are the sound driver (0x080EEEB4..0x080F1C70: `StartRequestedSfx` sfx start, `UpdateTracks` mixer, the sequencer); song volume at +0x39E (sound_engine.md), request halfword at +0x368 |
| MapScreen | 0x03001930 | users: the island-map state table map_screen_steps (run by `RunMapScreen`), the island-map sprite loaders, `_F_080EBB70` (map point records 0x17D7A7C) |
| PdaScreen | 0x0200A1D0 | users all PDA code (0x080BF110..0x080C6CF0): PDA background/menus, deck menu, dp digits (dorm from +0x20) |
| PromptState | 0x020278D0 | createQuestion writes +0/+1 and the four 0x200-byte answer slots (+0x201/+0x401/+0x601); the prompt variants use +0x801..+0x814; asked from duel effect code |

## Batch 4 (2026-10-15)

| Name | Address | Evidence |
|---|---|---|
| ScreenWork, SCREEN_WORK_SIZE 0x54 | 0x0202B0C0 | cleared as 0x54 by `_F_080A88AC`; users traced through the screen state tables: title (title_steps), boot (boot_steps), intro (ending_steps), name entry (name_entry_steps), PDA (pda_pages), card trade (card_trade_steps), password machine / pack select (shop_steps), duel puzzle (night_room_steps), lessons (puzzle_steps), debug menu (language_select_steps), island map (map_screen_steps), duel (link_duel_steps ...), in-duel card lists (turn_timer_x); deck_edit_steps, day_steps and 29 functions not tied to a screen. One shared name (user's choice) |

## Batch 5 (2026-10-15)

| Name | Address | Evidence |
|---|---|---|
| CardListParams, size 0x30 | 0x0200A270 | initCardListScreen clears it with CardListScreen and stores its arguments: 10-bit value at bits 11-20 of +0, pointer at +4, list kind (low 11 bits of +8, compared with 7), a field at bits 12-16 of +8; renderDuelFieldBackground picks the filter bar from +8 |
| DuelSettings | 0x02028200 | main user `ChooseDuelSettings` is the duel setup screen ('Select heads or tails', 'Select to go first or second', 'Are these settings OK?', 'Start Duel', 'Single', '%d minutes'); the duel-table functions 0x0809A9EC..0x0809BDDC read +0..+2 |
| TimedDuelScreen | 0x0202B000 | users: timedDuelSelectionSm, timedDuelRulesPopupSm, timedDuelPackChoiceSm and helpers |
| TargetSelect | 0x02027860 | users: duel functions asking for a target ('Select monster to destroy', 'Select opponent's monster to destroy', 'There is no card that can be the target' ...), incl. cardSpecificEffectDispatcher |

## crt0 (2026-10-15)

INTR_VECTOR 0x03007FFC (crt0 stores IrqHandler there; the BIOS IRQ vector),
STACK_SYS_TOP 0x03007800 / STACK_IRQ_TOP 0x03007E00 (the sp values crt0 sets),
in gba.inc; IrqHandlerTable 0x03000000 (IrqHandler calls the word for the
raised interrupt), in const.inc.

Paused 2026-10-15: the rest stay `UnkRam_<ADDR>` until they are understood. Open (need deeper tracing): 0x020214E0 (126 duel functions; byte at +0x90D used by
47), 0x02020C20 (a bitfield word shared by stateMachineDuelPhases, the AI
0x08061..0x0806A and the duel-quote code), 0x02020630 (duel and card trade).

Clear sizes seen (FastClearMemory), for the next batches: 0x02019F00 0x650,
0x02028160 0x98, 0x0200A2A0 0x1908, 0x0200BBB0 0xE19C, 0x0202B0C0 0x54.
