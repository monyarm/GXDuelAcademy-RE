#include "global.h"
#include "game/card.h"
#include "game/stat_text.h"
#include "game/text.h"
#include "structs/CardStats.h"

u16 HasVariableAtkDef(u32 card);
s32 FindStatText(u32 card);
void DrawTextMaskOnTiles(void *dst, u32 colors);

/* a monster's ATK and DEF, in the last two of the card's rows of 14 tiles (of 256 colors) */
void DrawPasswordCardStats(u16 card) {
    u8 *tiles = BG_TILE_ADDRESS(1, 2);
    u16 atk, def;
    s32 i;

    if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL || CARD_STATS_RACE(card_stats[card]) == TYPE_TRAP)
        return;
    atk = CARD_STATS_ATK(card_stats[card]) * 10;
    def = CARD_STATS_DEF(card_stats[card]) * 10;
    InitTextCanvas8bpp(14, 2);
    DRAW_STAT_LABELS();
    if (HasVariableAtkDef(card)) {
        const char *text;
        s32 length;
        s32 record = FindStatText(card);

        DRAW_STAT_TEXTS(record)
    } else {
        DRAW_STAT(atk, ATK_RIGHT)
        DRAW_STAT(def, DEF_RIGHT)
    }
    DrawTextMaskOnTiles(tiles + 16 * 14 * 64, 0x808);
}
