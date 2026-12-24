#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardStats.h"
#include "card_types.h"
extern const u32 card_stats[];

/* draws a monster's level stars, closer together from ten on, or a Spell's or Trap's subtype icon */
void F_08003004(u16 card) {
    s32 race = CARD_STATS_RACE(card_stats[card]);
    s32 level = CARD_STATS_LEVEL(card_stats[card]);
    u32 subtype = CARD_STATS_SUBTYPE(card_stats[card]);
    s32 i;

    AddOamEntry(SCREEN_POSITION(86, 6), OBJ_16x16, OBJ_TILE(0x3E2, 0, 7));
    switch (race) {
        case TYPE_DRAGON ... TYPE_REPTILE:
            for (i = 0; i < level; i++) {
                if (level <= 9u) AddOamEntry((92 - i * 8) | 22 << 16, OBJ_8x8, 1);
                else AddOamEntry((i * 80 / level + 20) | 22 << 16, OBJ_8x8, 1);
            }
            break;
        case TYPE_SPELL:
        case TYPE_TRAP:
            if (subtype != 0) AddOamEntry(SCREEN_POSITION(88, 21), OBJ_8x8, OBJ_TILE(0x3E6, 0, 8));
            break;
    }
}
