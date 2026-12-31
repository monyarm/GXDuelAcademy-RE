#include "global.h"

#define NAME_RIGHT           71
#define LETTER_WIDTH(letter) GetCharacterWidth(letter)
#define STAT_COLOR           TEXT_BLUE

#include "sheets.h"
#include "game/bg.h"
#include "game/card_name.h"
#include "game/gfx.h"
#include "game/scene.h"
#include "game/stat_text.h"
#include "game/text.h"
#include "structs/CardStats.h"
#include "structs/TextState.h"

const void *GetCardFrameScene(u16 card);
const void *GetCardFramePalette(u32 card);
void CopyData(void *dst, const void *src, u32 size);
u16 HasVariableAtkDef(u16 card);
s32 FindStatText(u16 card);
extern const u8 icon_attribute_small_light[], icon_attribute_small_light_pal[], icon_attribute_small_trap[],
    icon_attribute_small_trap_pal[], icon_attribute_small_spell[], icon_attribute_small_spell_pal[],
    ui_duel_subtype_marks_pal_main[], ui_system_debug_font_pal[];

/* where the parts lie from the first tile on, in rows of 32 */
#define NAME_TILE  16
#define ICON_TILE  (2 * 32 + 16)
#define STARS_TILE (4 * 32 + 16)
#define MARK_TILE  (STARS_TILE + 10) /* of a Spell's or Trap's subtype */
#define STATS_TILE (16 * 32)
#define MAX_STARS  11

/* and from the first palette on */
#define FRAME_PALETTE 0
#define TEXT_PALETTE  2
#define ICON_PALETTE  3
#define MARK_PALETTE  4 /* also of the stars */

#define TILE_AT(n)    OBJ_TILE_ADDRESS(tile + (n))
#define PALETTE_AT(n) ((u8 *)&OBJ_PLTT + (color + (n) * 16) * 2)
#define STATS         card_stats[card]

#define LOAD_NAME_AND_ICON(icon, number)                              \
    CopyTextToObj(TILE_AT(NAME_TILE), 0);                             \
    CopyData(PALETTE_AT(TEXT_PALETTE), ui_system_debug_font_pal, 32); \
    LoadTiles2D(TILE_AT(ICON_TILE), icon + (number) * 128, 2, 2);     \
    LoadDataInWordChuncks(PALETTE_AT(ICON_PALETTE), icon##_pal + (number) * 32, 32)

#define LOAD_SPELL_TRAP(icon)                                                                      \
    subtype = CARD_STATS_SUBTYPE(STATS);                                                           \
    LOAD_NAME_AND_ICON(icon, 0);                                                                   \
    if (subtype) {                                                                                 \
        FastClearMemory(TILE_AT(STARS_TILE), 12 * 32);                                             \
        LoadDataInWordChuncks(TILE_AT(MARK_TILE), ui_duel_subtype_marks + (subtype - 1) * 32, 32); \
        CopyData(PALETTE_AT(MARK_PALETTE), ui_duel_subtype_marks_pal_main, 32);                    \
    }

/* the two pixels of a byte, and the four of a halfword, in the other order */
static inline u32 SwapPixels(u32 pixels) {
    return (((u16)pixels & 0xF0) >> 4 & 15) | (pixels & 15) << 4;
}
static inline u16 FlipPixels(u32 pixels) {
    return SwapPixels((u16)pixels >> 8) | SwapPixels(pixels) << 8;
}

/* a card's frame, name, icon, and its level and stats or the mark of its subtype, as OBJ tiles from `tile` and colors
   from `color` on (EventShowCard) */
void LoadCardInfoGraphics(u32 card, u32 tile, u32 color) {
    const void *scene = GetCardFrameScene(card);
    SCENE_PARTS;
    SCENE_CELLS(32);
    u8 *out = OBJ_TILE_ADDRESS(tile);
    s32 i;
    s32 n; /* a row of pixels, later the card's record in card_stat_text */
    s32 subtype;
    const u8 *name;

    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        s32 id = *cells & SCREEN_ID_MASK;
        u16 flips = *cells++ & SCREEN_FLIP_MASK;
        u32 *dst = (u32 *)(out + LOW_BYTE(at) * 32 + HIGH_BYTE(at) * 32 * 32);

        if (flips & SCREEN_HFLIP) {
            for (n = 0; n < 8; n++) {
                u32 row = ((const u32 *)(tiles + id * 32))[n];

                *dst++ = HALVES(FlipPixels(row >> 16), FlipPixels(row));
            }
        } else if (flips & SCREEN_VFLIP) {
            for (n = 7; n >= 0; n--) *dst++ = ((const u32 *)(tiles + id * 32))[n];
        } else {
            CopyData(dst, tiles + id * 32, 32);
        }
    }
    CopyData(PALETTE_AT(FRAME_PALETTE), GetCardFramePalette(card), 32);

    InitTextCanvas(9, 2);
    TextState.wrap = 1;
    TextState.large = 1;
    TextState.line_gap = 16;
    SELECT_FONT_GLYPHS();
    if (IS_JAPANESE_ROM()) {
        u16 ink;

        name = card_names + card_name_offsets_lookup[card];
        ink = NAME_COLOR(card) | TEXT_UNREAD;
        DrawText(0, 0, ink, name);
    } else {
        s32 fits = 1;
        s32 x = 0;

        name = card_names + card_name_offsets_lookup[card];
        while (*name != 0 && fits) {
            s32 y;
            u8 letter = *name;

            DRAW_ASCII_NAME_LETTER(name, x, y, fits, card)
        }
    }

    switch ((s32)CARD_STATS_RACE(STATS)) {
        case TYPE_SPELL:
            LOAD_SPELL_TRAP(icon_attribute_small_spell)
            return;
        case TYPE_TRAP:
            LOAD_SPELL_TRAP(icon_attribute_small_trap)
            return;
        case TYPE_DRAGON ... TYPE_REPTILE:
            LOAD_NAME_AND_ICON(icon_attribute_small_light, CARD_STATS_ATTRIBUTE(STATS) - 1);
            FastClearMemory(TILE_AT(STARS_TILE), 12 * 32);
            break;
        default:
            return;
    }

    /* a star for each level, from the right */
    for (i = 0; i < MAX_STARS; i++) {
        if ((s32)CARD_STATS_LEVEL(STATS) >= MAX_STARS - i)
            LoadDataInWordChuncks(OBJ_TILE_ADDRESS(tile + STARS_TILE + i), ui_system_debug_font + 32, 32);
        else FastClearMemory(OBJ_TILE_ADDRESS(tile + STARS_TILE + i), 32);
    }
    CopyData(PALETTE_AT(MARK_PALETTE), ui_system_debug_font_pal, 32);

    InitTextCanvas(14, 2);
    DRAW_STAT_LABELS();
    n = -1;
    if (HasVariableAtkDef(card)) n = FindStatText(card);
    if (n == -1) {
        u32 atk = CARD_STATS_ATK(STATS) * 10;
        u32 def = CARD_STATS_DEF(STATS) * 10;

        DRAW_STAT(atk, ATK_RIGHT)
        DRAW_STAT(def, DEF_RIGHT)
    } else {
        const char *text;
        u32 length;

        DRAW_STAT_TEXTS(n)
    }
    DrawTextOnObj(TILE_AT(STATS_TILE), 0);
}
