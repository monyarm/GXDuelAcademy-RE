#include "global.h"
#include "structs/SpecialWin.h"

s32 RunExodiaWin(void);
s32 RunDestinyBoardWin(void);
s32 RunFinalCountdownWin(void);

/* 1 at the end */
u16 RunSpecialWin(void) {
    u16 done = 0;
    s32 result;

    switch ((s32)SpecialWinScreen.kind) {
        case WIN_EXODIA:
            result = RunExodiaWin();
            break;
        case WIN_DESTINY_BOARD:
            result = RunDestinyBoardWin();
            break;
        case WIN_FINAL_COUNTDOWN:
            result = RunFinalCountdownWin();
            break;
        default:
            goto end;
    }
    done = result;
end:
    return done;
}
