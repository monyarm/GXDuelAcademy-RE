#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 F_080B6FE8(u16 a0) {
    s32 v0;
    v0 = CARD_STATS_RACE(card_stats[a0]);
    switch (v0) {
        case 21:
            v0 = 22;
            break;
        case 22:
            v0 = 21;
            break;
    }
    return v0;
}
