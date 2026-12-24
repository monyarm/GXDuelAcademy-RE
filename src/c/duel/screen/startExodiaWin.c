#include "global.h"

s32 FadeOutToWhite(s32 speed);
void PlayMusic(u32 song);

/* fades to white, then starts the music; 1 when it is done */
s32 StartExodiaWin(void) {
    s32 done;

    if (!FadeOutToWhite(1)) {
        done = 0;
    } else {
        REG_DISPCNT = DISPCNT_WIN0 | DISPCNT_BG0;
        PlayMusic(15);
        done = 1;
    }
    return done;
}
