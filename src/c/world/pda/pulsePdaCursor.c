#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"

extern const u16 pda_cursor_colors[];

/* a color going through eight shades and back */
void PulsePdaCursor(void) {
    u16 step = (SysState.vblank_count >> 2) % 14u;

    if (step > 7) step = 14 - step;
    *(u16 *)((u8 *)&OBJ_PLTT + 0x1DE) = pda_cursor_colors[step];
}
