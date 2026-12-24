#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"

extern const u32 D_097F3818[]; /* pairs of colors */

/* two colors go up and down the ramp, a step every `frames` frames */
void PulseTwoColors(u16 frames) {
    u16 step = (u16)(SysState.vblank_count / frames) % 14u;
    vu16 *colors;
    u32 pair;

    if (step > 7) step = 14 - step;
    colors = (vu16 *)((u8 *)&OBJ_PLTT + 0x102);
    pair = D_097F3818[step];
    colors[0] = pair;
    colors[1] = pair >> 16;
}
