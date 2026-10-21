#include "global.h"

extern s32 card_stats[];
extern u16 card_total_number;

s32 F_080B6F58(u16 a0) {
    if (a0 > card_total_number || a0 == 0) {
        return -3;
    } else {
        switch ((u32)(248 << 17 & card_stats[a0]) >> 20) {
            case 22:
                return -1;
            case 21:
                return -2;
            default:
                return (u32)(card_stats[a0] & 240 << 21) >> 25;
        }
    }
}
