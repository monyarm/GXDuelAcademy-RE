#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"
extern const u8 keyboard_en[];
void DrawEnglishKeyboard(void) {
    s32 done = 0;
    const u8 *keys = keyboard_en;
    s32 y = 2;
    s32 row, column, x;
    u16 *map;
    u16 tile;
    TextState.large = 1;
    InitTextCanvas(27, 9);
    for (row = 0; row <= 3; row++) {
        x = 1;
        for (column = 0; column <= 25; column++) {
            u32 key = *keys++;
            if (key == 255) {
                done = 1;
                break;
            }
            DrawShadowedCharacter(0, key, x, y);
            x += 8;
        }
        if (done) break;
        y += 16;
    }
    CopyTextToBg((u8 *)&VRAM + 0x83A0, 0);
    map = (u16 *)((u8 *)&VRAM + 0x1184);
    tile = 29;
    for (row = 0; row <= 8; row++) {
        for (column = 0; column <= 26; column++) map[column] = tile++;
        map += 32;
    }
}
