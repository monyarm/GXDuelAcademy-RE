#include "global.h"
#include "sheets.h"
#include "game/card.h"
#include "game/card_icons.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/CardStatText.h"
#include "structs/CardTrade.h"
#include "structs/TextState.h"

extern const u8 dragon_icon[], icon_palettes[], icon_deck_marks_effect[], icon_deck_marks_effect_pal[];
extern const u8 ui_deck_stat_glyphs_pal[];
extern const u16 ui_card_info_frame_small_pal_normal[][16], card_thumb_palettes[][32],
    card_thumb_bitmaps[][512];
u16 HasVariableAtkDef(u32 card);
s32 FindStatText(u32 card);
void WriteNumberToBgMap(u16 *map, u16 number, u16 digits, u16 zeros);

static inline char FirstOfAtkText(s32 index) {
    return card_stat_text[index].atk[0];
}

static inline char FirstOfDefText(s32 index) {
    return card_stat_text[index].def[0];
}

/* the picture, name and values of a card in a trade */
void ShowTradeCard(u16 card) {
    s32 i, j;
    u16 *map;
    u16 tile;
    s32 mark;
    s32 width, columns;
    const u16 *pixels;
    u8 frame;

    LOAD_PALETTES(BG_PALETTE(3), ui_deck_stat_glyphs_pal, 1);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xAA), ui_deck_stat_glyphs, 14 * 32);
    WriteNumberToBgMap(BG_MAP_CELL(0, 9, 7), card, 4, 1);
    if (CARD_STATS_RACE(card_stats[card]) <= 20) {
        map = BG_MAP_CELL(0, 11, 7);
        for (i = 0; i < 12; i++) {
            if (i < (s32)CARD_STATS_LEVEL(card_stats[card])) *map = MAP_TILE(0xB5, 3);
            else *map = 0;
            map++;
        }
        LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xB8),
                              icon_attribute_large_light + (CARD_STATS_ATTRIBUTE(card_stats[card]) - 1) * 128,
                              128);
        LoadDataInWordChuncks(
            BG_PALETTE(4), icon_attribute_large_light_pal + (CARD_STATS_ATTRIBUTE(card_stats[card]) - 1) * 32,
            32);
        LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xBC),
                              dragon_icon + (CARD_STATS_RACE(card_stats[card]) - 1) * 128, 128);
        LoadDataInWordChuncks(BG_PALETTE(5), icon_palettes + (CARD_STATS_RACE(card_stats[card]) - 1) * 32,
                              32);
        mark = 0;
        switch ((s32)CARD_STATS_CATEGORY(card_stats[card])) {
            case CATEGORY_EFFECT:
                if (GetToonClass(card)) mark = 2;
                else if (IsUnionMonster(card)) mark = 3;
                else if (IsSpiritMonster(card)) mark = 4;
                break;
            case CATEGORY_FUSION:
            case CATEGORY_RITUAL:
                if (IsEffectMonster(card)) mark = 1;
                else mark = 0;
                break;
        }
        map = BG_MAP_CELL(0, 21, 10);
        if (mark) {
            s32 first = (mark - 1) * 4 + 192;

            LoadDataInWordChuncks(BG_TILE_ADDRESS(1, first), icon_deck_marks_effect + (mark - 1) * 128, 128);
            LoadDataInWordChuncks(BG_PALETTE(mark + 6), icon_deck_marks_effect_pal + (mark - 1) * 32, 32);
            tile = first;
            for (i = 0; i < 2; i++) {
                map[i] = MAP_TILE(tile, mark + 6);
                map[i + 32] = MAP_TILE(tile + 2, mark + 6);
                tile++;
            }
        } else {
            for (i = 0; i < 2; i++) {
                map[i] = 0;
                map[i + 32] = 0;
            }
        }
        map = BG_MAP_CELL(0, 10, 10);
        tile = 184;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 2; j++) {
                map[j] = MAP_TILE(tile, 4);
                map[j + 2] = MAP_TILE(tile + 4, 5);
                tile++;
            }
            map += 32;
        }
        map = BG_MAP_CELL(0, 15, 10);
        tile = 182;
        for (i = 0; i < 2; i++) {
            *map = MAP_TILE(tile++, 3);
            map += 32;
        }
        if (HasVariableAtkDef(card)) {
            if (FirstOfAtkText(FindStatText(card)) == '?') {
                map = BG_MAP_CELL(0, 19, 10);
                *map = MAP_TILE(0xB4, 3);
            } else WriteNumberToBgMap(BG_MAP_CELL(0, 19, 10), CARD_STATS_ATK(card_stats[card]) * 10, 4, 0);
        } else WriteNumberToBgMap(BG_MAP_CELL(0, 19, 10), CARD_STATS_ATK(card_stats[card]) * 10, 4, 0);
        if (HasVariableAtkDef(card) && FirstOfDefText(FindStatText(card)) == '?') {
            map = BG_MAP_CELL(0, 19, 11);
            *map = MAP_TILE(0xB4, 3);
        } else WriteNumberToBgMap(BG_MAP_CELL(0, 19, 11), CARD_STATS_DEF(card_stats[card]) * 10, 4, 0);
    } else {
        map = BG_MAP_CELL(0, 10, 7);
        for (i = 0; i < 12; i++) *map++ = 0;
        map = BG_MAP_CELL(0, 15, 10);
        for (i = 0; i < 5; i++) {
            map[i] = 0;
            map[i + 32] = 0;
        }
        map = BG_MAP_CELL(0, 21, 10);
        for (i = 0; i < 2; i++) {
            map[i] = 0;
            map[i + 32] = 0;
        }
        LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xB8), ATTRIBUTE_ICON(card_stats[card]), 128);
        LoadDataInWordChuncks(BG_PALETTE(4), ATTRIBUTE_ICON_PALETTE(card_stats[card]), 32);
        map = BG_MAP_CELL(0, 10, 10);
        tile = 184;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 2; j++) map[j] = MAP_TILE(tile++, 4);
            map += 32;
        }
        if (CARD_STATS_SUBTYPE(card_stats[card])) {
            LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xBC), SPELL_TRAP_ICON(card_stats[card]), 128);
            LOAD_PALETTES(BG_PALETTE(5), icon_spell_trap_pal, 1);
        }
        map = BG_MAP_CELL(0, 12, 10);
        tile = 188;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 2; j++) {
                if (CARD_STATS_SUBTYPE(card_stats[card])) map[j] = MAP_TILE(tile++, 5);
                else map[j] = 0;
            }
            map += 32;
        }
    }
    map = BG_MAP_CELL(1, 0, 8);
    tile = 0x120;
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 32; j++) {
            if (j <= 24) map[j] = MAP_TILE(tile++, 2);
            else {
                map[j] = 0;
                tile++;
            }
        }
        map += 32;
        tile += 32;
    }
    FastClearMemory(BG_TILE_ADDRESS(1, 0x120), 0x1000);
    CardTrade.scroll = -48;
    REG_BG1HOFS = (s8)CardTrade.scroll;
    InitTextCanvasWrap(64, 2, 1, 3);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 2, 0x2008, CardName(card));
    DrawText(2, 2, 7, CardName(card));
    CopyTextToBg(BG_TILE_ADDRESS(1, 0x120), 0);
    width = GetTextWidth(CardName(card));
    if (width & 7) columns = width / 8 + 1;
    else columns = width / 8;
    if (width >= 190) {
        CardTrade.next_column = 0;
        CardTrade.text_width = columns;
        CardTrade.text_scrolls = 1;
    } else CardTrade.text_scrolls = 0;
    LoadDataInWordChuncks(OBJ_PALETTE(4), card_thumb_palettes[card], 64);
    pixels = card_thumb_bitmaps[card];
    map = (u16 *)OBJ_TILE_ADDRESS(0xE8);
    for (i = 0; i < 4; i++) {
        for (j = 0; j < 128; j++) map[j] = *pixels++ + 0x4040;
        map += 512;
    }
    switch ((s32)CARD_KIND(card_stats[card])) {
        case CARD_KIND_SPELL:
        case CARD_KIND_TRAP:
            frame = CARD_KIND(card_stats[card]) - 3;
            break;
        default:
            frame = CARD_KIND(card_stats[card]);
            break;
    }
    LoadDataInWordChuncks(OBJ_PALETTE(3), ui_card_info_frame_small_pal_normal[frame], 32);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0xE0), ui_card_info_frame_small);
}
