#include "global.h"
#include "game/gfx.h"

/* the windows around the duel screen's answers: 0 none, 2 two rows closer together */
void SetAnswerWindows(u16 kind) {
    s32 first = 48;
    s32 second = 112;

    if (kind != 0) {
        if (kind == 2) {
            first = 40;
            second = 88;
        }
        REG_WIN0H = WINDOW_RANGE(53, 187);
        REG_WIN0V = (first + 27) | (first + 5) << 8;
        REG_WIN1H = WINDOW_RANGE(53, 187);
        REG_WIN1V = (second + 27) | (second + 5) << 8;
        REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
        REG_WINOUT = WINCNT_ALL;
        REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
    } else {
        REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
    }
    ClearScreenFade();
}
