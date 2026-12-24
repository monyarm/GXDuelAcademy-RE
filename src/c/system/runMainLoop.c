#include "global.h"
#include "game/screen.h"
#include "structs/SysState.h"

void BeginFrame(void);
s32 RunDay(void);

/* runs the current screen once a frame, a new day when it ends */
void RunMainLoop(void) {
    while (1) {
        SysState.vblank_flags &= ~1;
        while (!(SysState.vblank_flags & 1));
        SysState.frame_count++;
        BeginFrame();
        if (SysState.unk_1EC) ((void (*)(void))SysState.unk_1EC)();
        if (SysState.screen == NULL) SysState.screen = (ScreenFunc)RunDay;
        if ((u16)SysState.screen()) StartScreen((ScreenFunc)RunDay);
    }
}
