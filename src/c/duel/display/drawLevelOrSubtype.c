#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardDetailScreen.h"
#include "structs/CardStats.h"
#include "card_types.h"
extern const u32 card_stats[];

/* closer together from ten stars on */
void DrawLevelOrSubtype(u16 card) {
    enum Type race = CARD_STATS_RACE(card_stats[card]);
    s32 level = CARD_STATS_LEVEL(card_stats[card]);
    u32 subtype = CARD_STATS_SUBTYPE(card_stats[card]);
    s32 i;

    AddOamEntry(SCREEN_POSITION(86, 6), OBJ_16x16, OBJ_TILE(CARD_DETAIL_ICON_TILE, 0, 7));
    switch (race) {
        case TYPE_DRAGON ... TYPE_REPTILE:
            for (i = 0; i < level; i++) {
                if (level <= 9u) AddOamEntry(POSITION(92 - i * 8, 22), OBJ_8x8, CARD_DETAIL_STAR_TILE);
                else AddOamEntry(POSITION(i * 80 / level + 20, 22), OBJ_8x8, CARD_DETAIL_STAR_TILE);
            }
            break;
        case TYPE_SPELL:
        case TYPE_TRAP:
            if (subtype != 0)
                AddOamEntry(SCREEN_POSITION(88, 21), OBJ_8x8, OBJ_TILE(CARD_DETAIL_MARK_TILE, 0, 8));
            break;
    }
}
