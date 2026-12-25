#include "global.h"
#include "game/gfx.h"

#define DIGIT_TILE 18

/* right-aligned: position is that of the last digit; with `padded` always `digits` digits, else as many as it has */
void DrawFieldNumber(u32 position, u16 number, u8 digits, u16 palette, u16 padded, u8 priority) {
    u16 x = position;
    u16 y = SCREEN_Y(position);

    if (padded) {
        s32 i;

        for (i = 0; i < digits; i++) {
            AddOamEntry(POSITION(x - i * 5, y), OBJ_8x8,
                        OBJ_TILE(number % 10 + DIGIT_TILE, priority, palette));
            number /= 10;
        }
    } else {
        do {
            AddOamEntry(POSITION(x, y), OBJ_8x8, OBJ_TILE(number % 10 + DIGIT_TILE, priority, palette));
            x -= 5;
            number /= 10;
        } while (number);
    }
}
