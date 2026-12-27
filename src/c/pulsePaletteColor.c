#include "global.h"
#include "structs/TextState.h"

extern const u16 pulse_palette_ramp[];

void PulsePaletteColor(u16 palette, u16 color, u16 time) {
    u16 *entry = (u16 *)OBJ_PALETTE(palette);
    u16 step;

    entry += color;
    step = time % 14u;
    *entry = pulse_palette_ramp[step];
}
