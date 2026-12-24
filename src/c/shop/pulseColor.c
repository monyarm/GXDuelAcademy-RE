#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"

extern const u16 password_color_ramp[];

/* one color goes up and down the ramp, a step every `frames` frames */
void PulseColor(u16 frames) {
    u16 step = (u16)(SysState.vblank_count / frames) % 14u;

    if (step > 7) step = 14 - step;
    *(u16 *)((u8 *)&OBJ_PLTT + 0xEE) = password_color_ramp[step];
}
