#include "global.h"
#include "structs/SaveData.h"

extern u32 rom_game_code;

s32 DrawCharacter(u16 a0, u32 a1, u32 a2, u16 a3) {
    s32 v0;
    if (REGION_JP ? (((u8 *)&SaveData)[0] & 7) != 0 : (u32)((u16 *)&rom_game_code)[1] >> 8 != 74) {
        v0 = DrawAsciiGlyph((u8)a0, a1, a2, a3);
    } else {
        v0 = DrawSjisGlyph(a0, a1, a2, a3);
    }
    return v0;
}
