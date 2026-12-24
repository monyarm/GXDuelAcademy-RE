#include "global.h"
#include "game/screen.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void AddOpenedCardsToTrunk(void);

/* the pack's cards go to the trunk */
s32 ClosePackOpening(void) {
    STOP_SCREEN();
    AddOpenedCardsToTrunk();
    SysState.vblank_callback = CardListScreen.vblank_callback;
    return 1;
}
