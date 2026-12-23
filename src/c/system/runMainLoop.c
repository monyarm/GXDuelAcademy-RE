#include "global.h"
#include "game/screen.h"
#include "structs/SysState.h"

void F_080E1984(void);
s32 RunDay(void);

/* the main loop: runs the current screen once a frame, a new day when it ends */
void RunMainLoop(void) {
    while (1) {
        SysState.vblank_flags &= ~1;
        while (!(SysState.vblank_flags & 1));
        SysState.frame_count++;
        F_080E1984();
        if (SysState.unk_1EC) ((void (*)(void))SysState.unk_1EC)();
        if (SysState.screen == NULL) SysState.screen = (ScreenFunc)RunDay;
        if ((u16)SysState.screen()) StartScreen((ScreenFunc)RunDay);
    }
}
