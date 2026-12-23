#include "global.h"
#include "structs/SysState.h"
void F_080F0884(void);

/* the VBlank interrupt's handler */
void VBlankIntr(void) {
    SysState.vblank_flags |= 1;
    SysState.vblank_count++;
    if (SysState.vblank_timer_on) SysState.vblank_timer++;
    if (!(SysState.vblank_flags & 2)) {
        SysState.vblank_flags |= 2;
        F_080F0884();
        if (SysState.vblank_callback != NULL) SysState.vblank_callback();
        if (SysState.vblank_callback_2 != NULL) SysState.vblank_callback_2();
        SysState.vblank_flags &= ~2;
    }
}

/* nothing calls it */
void Hang(void) {
    while (1);
}
