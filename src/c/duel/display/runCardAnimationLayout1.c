#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

u16 ShowCardLeaveLayout1(u32 kind);
u16 ShowDeckShuffleLayout1(u32 player);
u16 ShowHandLayout1(u32 player);
u16 ShowCardArriveLayout1(u32 card);

u32 RunCardAnimationLayout1(void) {
    switch (DuelState.screen_param) {
        case 1:
        case 2:
            return ShowCardLeaveLayout1((u8)DuelState.screen_param);
        case 4:
        case 5:
            return ShowDeckShuffleLayout1(ACTION_PLAYER());
        case 6:
        case 7:
            return ShowHandLayout1(ACTION_PLAYER());
        case 3:
            return ShowCardArriveLayout1(ActionQueue.current.params[0]);
    }
    return 1;
}
