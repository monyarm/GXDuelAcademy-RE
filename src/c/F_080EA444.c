#include "global.h"
#include "game/screen.h"

void FadeOutMusic(void);

s32 F_080EA444(void) {
    STOP_SCREEN();
    FadeOutMusic();
    return 1;
}
