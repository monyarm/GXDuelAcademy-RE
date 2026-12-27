#include "global.h"
#include "game/screen.h"

void FadeOutMusic(void);

s32 StopPuzzleScreen(void) {
    STOP_SCREEN();
    FadeOutMusic();
    return 1;
}
