#include "global.h"
#include "structs/CardStats.h"

extern u8 BaseMemoryAddr;
extern s32 card_stats[];

s32 F_080B0948(u16 a0) {
    if ((32 & BaseMemoryAddr) != 0) {
        if (CARD_STATS_RACE(card_stats[a0]) != 21) {
            if (CARD_STATS_RACE(card_stats[a0]) == 22 && CARD_STATS_SUBTYPE(card_stats[a0]) == 5) return 1;
        } else {
            if (CARD_STATS_SUBTYPE(card_stats[a0]) != 1) return 1;
        }
    }
    return 0;
}
