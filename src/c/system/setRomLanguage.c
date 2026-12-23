#include "global.h"

extern u32 rom_game_code;

void SetRomLanguage(void) {
    if ((u32)((u16 *)&rom_game_code)[1] >> 8 == 74) {
        SetLanguage(0);
    } else {
        SetLanguage(1);
    }
}
