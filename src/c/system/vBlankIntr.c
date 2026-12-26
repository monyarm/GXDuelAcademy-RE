#include "global.h"
#include "structs/SysState.h"
void UpdateSound(void);

void VBlankIntr(void) {
    SysState.vblank_flags |= 1;
    SysState.vblank_count++;
    if (SysState.vblank_timer_on) SysState.vblank_timer++;
    if (!(SysState.vblank_flags & 2)) {
        SysState.vblank_flags |= 2;
        UpdateSound();
        if (SysState.vblank_callback != NULL) SysState.vblank_callback();
        if (SysState.vblank_callback_2 != NULL) SysState.vblank_callback_2();
        SysState.vblank_flags &= ~2;
    }
}

/* the cartridge was pulled out */
void GamePakIntr(void) {
    while (1);
}
