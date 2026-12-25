#include "global.h"

extern const s16 sine_table[];

/* where the line at an angle is at x */
static inline s32 Slope(s32 angle, s32 x) {
    const s16 *table = sine_table;
    const s16 *cosine = &table[angle + 96 & 127];
    const s16 *sine = &table[angle & 127];
    return *cosine * x / *sine;
}

/* the direction of (x, y), 128 to a full turn */
u16 GetAngle(s32 x, s32 y) {
    s32 angle;

    if (x >= 0) {
        if (x == 0) {
            if (y <= 0) return 127;
            return 64;
        }
        angle = 1;
        do {
            if (y < Slope(angle, x)) break;
            angle++;
        } while (angle <= 63);
    } else {
        angle = 65;
        do {
            if (y > Slope(angle, x)) break;
            angle++;
        } while (angle <= 127);
    }
    return angle - 1;
}
