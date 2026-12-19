#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 GetCardRaceSortKey(u16 card) {
    s32 v0;
    v0 = CARD_STATS_RACE(card_stats[card]);
    switch (v0) {
        case TYPE_TRAP:
            v0 = TYPE_SPELL;
            break;
        case TYPE_SPELL:
            v0 = TYPE_TRAP;
            break;
    }
    return v0;
}
