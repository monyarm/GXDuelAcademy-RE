#include "global.h"

void FormatTimeMMSS(u32 seconds, u8 *out) {
    s32 minutes;
    s32 remaining_seconds;
    minutes = __divsi3(seconds, 60);
    remaining_seconds = __modsi3(seconds, 60);
    *out = __modsi3(__divsi3(minutes, 10), 10) + 48;
    out[1] = __modsi3(minutes, 10) + 48;
    out[2] = 58;
    out[3] = __modsi3(__divsi3(remaining_seconds, 10), 10) + 48;
    out[4] = __modsi3(remaining_seconds, 10) + 48;
    out[5] = 0;
}
