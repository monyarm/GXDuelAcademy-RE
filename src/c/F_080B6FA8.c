#include "global.h"

extern s32 card_stats[];
extern u16 card_total_number;

s32 F_080B6FA8(u16 a0) {
    if (a0 > card_total_number || a0 == 0) {
        return 0;
    } else {
        switch ((u32)(248 << 17 & card_stats[a0]) >> 20) {
            case 21:
                return 9;
            case 22:
                return 8;
            default:
                return (u32)card_stats[a0] >> 29;
        }
    }
}
