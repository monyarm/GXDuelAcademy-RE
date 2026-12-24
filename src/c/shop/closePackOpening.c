#include "global.h"
#include "game/screen.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void F_080D2678(void);

/* the pack's cards go to the trunk */
s32 ClosePackOpening(void) {
    STOP_SCREEN();
    F_080D2678();
    SysState.vblank_callback = CardListScreen.vblank_callback;
    return 1;
}
