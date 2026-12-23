#include "global.h"

extern u32 rom_game_code;

s32 F_080A9458(void) {
    u16 v0;
    if ((u32)((u16 *)&rom_game_code)[1] >> 8 != 74) {
        v0 = F_080A9B74();
    } else {
        v0 = UpdateNameEntry();
    }
    return v0;
}
