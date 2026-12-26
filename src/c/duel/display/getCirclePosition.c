#include "global.h"
#include "structs/TextState.h"
extern const s16 sine_table[];

/* the screen position of the n-th of 20 things on a circle */
u32 GetCirclePosition(s32 radius, u8 angle, s32 n) {
    s32 turn = -(n * 128);
    u8 step;
    s32 x, y;

    if (turn % 20 > 4) step = turn / 20 + 1;
    else step = turn / 20;
    angle += step;
    x = radius * sine_table[angle & 127] / 256 + 120;
    y = radius * sine_table[(angle + 32) & 127] / 256 + 64;
    return POSITION((u16)x, y);
}
