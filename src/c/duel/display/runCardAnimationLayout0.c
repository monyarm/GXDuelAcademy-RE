#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

u16 ShowCardLeaveLayout0(u32 kind);
u16 ShowDeckShuffleLayout0(u32 player);
u16 ShowHandLayout0(u32 player);
u16 ShowCardArriveLayout0(u32 card);

u32 RunCardAnimationLayout0(void) {
    switch (DuelState.screen_param) {
        case 1:
        case 2:
            return ShowCardLeaveLayout0((u8)DuelState.screen_param);
        case 4:
        case 5:
            return ShowDeckShuffleLayout0(ACTION_PLAYER());
        case 6:
        case 7:
            return ShowHandLayout0(ACTION_PLAYER());
        case 3:
            return ShowCardArriveLayout0(ActionQueue.current.params[0]);
    }
    return 1;
}
