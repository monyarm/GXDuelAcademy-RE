#include "global.h"
#include "structs/SysState.h"

/* copies colours darkened or lightened by a level that swings with the frames; pulse: the level's
   middle (256 for the colour itself) in the low halfword, its swing in the high one */
void PulsePalette(u16 *dst, const u16 *src, u8 count, u32 pulse) {
    s32 frame = SysState.vblank_count & 63;
    u16 swing = HIGH_HALF(pulse);
    s16 low;
    u16 range;
    s32 level, i;

    low = pulse - swing;
    range = swing * 2;
    if (low < 0) low = 0;
    if (frame <= 31) level = low + frame * range / 32;
    else level = low + range - (frame - 32) * range / 32;
    for (i = 0; i < count; i++) {
        u16 red = (*src & 31) * level / 256;
        u16 green = (*src >> 5 & 31) * level / 256;
        u16 blue = (*src >> 10 & 31) * level / 256;

        if (red > 31) red = 31;
        if (green > 31) green = 31;
        if (blue > 31) blue = 31;
        *dst = (blue & 31) << 10 | (green & 31) << 5 | (red & 31);
        dst++;
        src++;
    }
}
