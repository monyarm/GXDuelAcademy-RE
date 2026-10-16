#include "global.h"

extern u32 rom_game_code;

void F_080E14A8(void) {
    if ((u32)((u16 *)&rom_game_code)[1] >> 8 == 74) {
        F_080E14A4(0);
    } else {
        F_080E14A4(1);
    }
}
