#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 GetCardRaceSortKey(u16 card) {
    enum Type sort_key;
    sort_key = CARD_STATS_RACE(card_stats[card]);
    switch (sort_key) {
        case TYPE_TRAP:
            sort_key = TYPE_SPELL;
            break;
        case TYPE_SPELL:
            sort_key = TYPE_TRAP;
            break;
    }
    return sort_key;
}
