#include "global.h"

extern s32 card_stats[];

s32 F_080ABADC(u16 a0, u16 a1) {
    s16 v0;
    switch (a1 - 1) {
        case 0:
            return (u32)card_stats[a0] >> 29;
        case 1:
            return (u32)(card_stats[a0] & 248 << 17) >> 20;
        case 2:
            return (u32)(card_stats[a0] & 224 << 12) >> 17;
        case 3:
            return (u32)(card_stats[a0] & 240 << 21) >> 25;
        case 4:
            v0 = (u32)(card_stats[a0] << 14) >> 23;
            return v0 * 10;
        case 5:
            v0 = card_stats[a0] & 511;
            return v0 * 10;
        default:
            return -1;
    }
}
