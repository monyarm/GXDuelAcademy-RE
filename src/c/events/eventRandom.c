#include "global.h"
#include "game/event.h"

s32 Random(void);
s32 Mod(s32 numerator, s32 denominator);

/* 0..count - 1, for a switch command */
s32 EventRandom(const u16 *args) {
    s32 count = args[0];

    if (count != 0) UnkRam_03002EC0.result = Mod(Random() & 0xFFFF, count);
    else UnkRam_03002EC0.result = count;
    return 1;
}
