#include "global.h"

extern s32 card_stats[];

s32 F_080DD55C(u16 a0) {
    if ((u32)(248 << 17 & card_stats[a0]) >> 20 <= 20 && (u32)(card_stats[a0] & 192 << 12) >> 18 == 3) {
        return 1;
    } else {
        return 0;
    }
}
