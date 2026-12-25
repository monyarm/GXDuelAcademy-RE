#include "global.h"
#include "structs/ScreenWork.h"
#include "game/activation_settings.h"
#include "game/card.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

extern const u16 card_total_number;
extern const u16 ui_card_info_frame_small_pal_normal[][16], card_thumb_palettes[][32],
    card_thumb_bitmaps[][512];
extern const u8 ui_card_info_frame_small[];
void FastClearMemory(void *dst, u32 size);
u32 GetCardLimit(u16 card);
void DrawNumberOnObj(u16 tile, u16 number, u16 digits);

/* the monster's category, or 7 for a Spell and 8 for a Trap */
#define CARD_KIND(stats)                       \
    (CARD_STATS_RACE(stats) == TYPE_SPELL  ? 7 \
     : CARD_STATS_RACE(stats) == TYPE_TRAP ? 8 \
                                           : CARD_STATS_CATEGORY(stats))
#define SCREEN ACTIVATION_SETTING_SCREEN

/* the card's number, name and small picture; outside of a duel the name shows the card's limit */
void LoadActivationSettingCard(u16 in_duel) {
    const char *name;
    s32 width, tiles;
    u16 *map;
    const u16 *pixels;
    u16 tile;
    s32 x, y;
    u8 frame;

    DrawNumberOnObj(904, SCREEN->card, 4);
    REG_BG1HOFS = 208;
    TextState.large = 1;
    FastClearMemory((u8 *)&VRAM + 0xC000, 32);
    InitTextCanvas(64, 2);
    if (SCREEN->card <= card_total_number && SCREEN->card != 0) {
        name = IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES ? card_names_jp + card_name_offsets_jp[SCREEN->card]
                                                        : card_names + card_name_offsets_lookup[SCREEN->card];
        width = GetTextWidth(name);
        if (width % 8) tiles = width / 8 + 1;
        else tiles = width / 8;
        if (width > 189) {
            SCREEN->name_runs = 1;
            SCREEN->name_width = tiles;
            SCREEN->name_column = 0;
            SCREEN->name_scroll = 208;
        }
        map = (u16 *)((u8 *)&PLTT + 2);
        *map = 0;
        if (!in_duel) SCREEN->limit = GetCardLimit(SCREEN->card);
        DrawText(2, 2, 0x2001, name);
        DrawText(2, 2, 7, name);
        CopyTextToBg((u8 *)&VRAM + 0xC020, 0);
        map = (u16 *)((u8 *)&VRAM + 0xC00);
        tile = 1;
        for (y = 0; y < 2; y++) {
            for (x = 0; x < 32; x++) {
                if (x <= 24) {
                    map[x] = tile++;
                } else {
                    map[x] = 0;
                    tile++;
                }
            }
            map += 32;
            tile += 32;
        }
    }
    switch ((s32)CARD_KIND(card_stats[SCREEN->card])) {
        case 7:
        case 8:
            frame = CARD_KIND(card_stats[SCREEN->card]) - 3;
            break;
        default:
            frame = CARD_KIND(card_stats[SCREEN->card]);
            break;
    }
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 11 * 32, ui_card_info_frame_small_pal_normal[frame], 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(704), ui_card_info_frame_small, 8, 8);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 12 * 32, card_thumb_palettes[SCREEN->card], 64);
    pixels = card_thumb_bitmaps[SCREEN->card];
    map = (u16 *)OBJ_TILE_ADDRESS(712);
    for (y = 0; y < 4; y++) {
        for (x = 0; x < 128; x++) map[x] = *pixels++ + 0xC0C0; /* two pixels, in the colors from 192 on */
        map += 512;
    }
}
