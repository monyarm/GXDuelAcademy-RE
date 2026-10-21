#include "global.h"

extern u8 BaseMemoryAddr;
extern s32 card_stats[];

s32 F_080B0948(u16 a0) {
    if ((32 & BaseMemoryAddr) != 0) {
        if ((u32)(248 << 17 & card_stats[a0]) >> 20 != 21) {
            if ((u32)(248 << 17 & card_stats[a0]) >> 20 == 22 && (u32)(card_stats[a0] & 224 << 12) >> 17 == 5) return 1;
        } else {
            if ((u32)(card_stats[a0] & 224 << 12) >> 17 != 1) return 1;
        }
    }
    return 0;
}
