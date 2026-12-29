#include "global.h"
#include "game/screen.h"

s32 CloseCardList(void) {
    STOP_SCREEN();
    SysState.vblank_callback = CardListScreen.vblank_callback;
    return 1;
}
