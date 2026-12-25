#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

extern struct
{
    u8 unk_0[8];
    u32 screen;
} DuelStateScreen asm("DuelState");
u16 ShowCardLeaveLayout2(u32 screen);
u16 ShowDeckShuffleLayout2(u32 player);
u16 AnimateOpeningHand(u32 player);
u16 ShowCardArriveLayout2(u32 card);

u32 RunCardAnimationLayout2(void) {
    switch (DuelStateScreen.screen) {
        case 1:
        case 2:
            return ShowCardLeaveLayout2((u8)DuelStateScreen.screen);
        case 4:
        case 5:
            return ShowDeckShuffleLayout2(ACTION_PLAYER());
        case 6:
        case 7:
            return AnimateOpeningHand(ACTION_PLAYER());
        case 3:
            return ShowCardArriveLayout2(ActionQueue.current.params[0]);
    }
    return 1;
}
