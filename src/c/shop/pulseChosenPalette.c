#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"

extern const u16 D_097F3848[];

/* makes the chosen one of four OBJ palettes' color 1 pulse and blackens that of the others */
void PulseChosenPalette(u16 chosen) {
    u16 step = (SysState.vblank_count >> 2) % 14u;
    s32 i;

    if (step > 7) step = 14 - step;
    for (i = 0; i < 4; i++) {
        if (i == chosen) ((u16 *)&OBJ_PLTT)[65 + i * 48] = D_097F3848[step];
        else ((u16 *)&OBJ_PLTT)[65 + i * 48] = 0;
    }
}
