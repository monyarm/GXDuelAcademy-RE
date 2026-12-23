#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/text_pool.h"

s32 F_080DE6B8(void);
void F_080E08DC(s32 x, s32 y, u32 flags, s32 digit);
s32 Mod(s32, s32);

/* the exam's points: two digits and the word, as sprites */
void DrawExamPoints(s32 points) {
    s32 tile = 158;
    u32 digit;

    TextState.large = 1;
    TextState.wrap = 1;
    SELECT_FONT_GLYPHS();
    digit = Div(points, 10);
    if (digit > 99) digit = 99;
    InitTextCanvas(2, 2);
    if (digit) {
        s32 x = F_080DE6B8() + 1;

        F_080E08DC(x, 1, 0x2107, digit);
        F_080E08DC(x, 1, 0x109, digit);
    }
    CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
    tile = 222;
    digit = Mod(points, 10);
    InitTextCanvas(2, 2);
    F_080E08DC(1, 1, 0x2107, digit);
    F_080E08DC(1, 1, 0x109, digit);
    CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
    tile += 64;
    InitTextCanvas(2, 2);
    DrawText(1, 1, 0x2107, str_points);
    DrawText(1, 1, 0x109, str_points);
    CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
}
