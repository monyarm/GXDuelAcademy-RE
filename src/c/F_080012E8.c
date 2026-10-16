#include "global.h"

extern u32 rom_game_code;

s32 F_080012E8(void) {
    u16 v0;
    if ((u32)((u16 *)&rom_game_code)[1] >> 8 != 74) {
        v0 = F_08001094();
    } else {
        v0 = F_08000E88();
    }
    return v0;
}
