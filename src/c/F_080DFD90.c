#include "global.h"

extern u32 rom_game_code;

s32 F_080DFD90(u16 a0, u32 a1, u32 a2, u16 a3) {
    s32 v0;
    if ((u32)((u16 *)&rom_game_code)[1] >> 8 != 74) {
        v0 = F_080DFB58((u8)a0, a1, a2, a3);
    } else {
        v0 = F_080DFB34(a0, a1, a2, a3);
    }
    return v0;
}
