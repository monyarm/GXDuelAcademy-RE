#include "global.h"
#include "audio_ids.h"

s32 FadeOutToWhite(s32 speed);
void PlayMusic(enum Music song);

/* 1 when it is done */
s32 StartExodiaWin(void) {
    s32 done;

    if (!FadeOutToWhite(1)) {
        done = 0;
    } else {
        REG_DISPCNT = DISPCNT_WIN0 | DISPCNT_BG0;
        PlayMusic(MUSIC_EXODIA_WIN);
        done = 1;
    }
    return done;
}
