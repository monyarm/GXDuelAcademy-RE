#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* the second parameter has a bit per CARD_FLAG_SPECIAL_SUMMON_BIT_* */
static inline void SetSpecialSummonFlags(u32 player, u32 zone) {
    ClearCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_1);
    ClearCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_2);
    ClearCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_3);
    ClearCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_4);
    if (ActionQueue.current.params[1] & MASK_BIT(0))
        SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_0);
    if (ActionQueue.current.params[1] & MASK_BIT(1))
        SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_1);
    if (ActionQueue.current.params[1] & MASK_BIT(2))
        SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_2);
    if (ActionQueue.current.params[1] & MASK_BIT(3))
        SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_3);
    if (ActionQueue.current.params[1] & MASK_BIT(4))
        SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMON_BIT_4);
}

void ActionSetSpecialSummonFlags(void) {
    u16 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    u16 zone = LOCATION_SLOT(ActionQueue.current.params[0]);
    SetSpecialSummonFlags(player, zone);
    ClearCardFlag(player, zone, CARD_FLAG_CANNOT_ATTACK);
    SetCardFlag(player, zone, CARD_FLAG_SUMMONED_THIS_TURN);
    ActionQueue.running = 0;
}
