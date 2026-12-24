#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

static inline void SetSummonFlags(u32 player, u32 zone) {
    ClearCardFlag(player, zone, CARD_FLAG_NORMAL_SUMMONED);
    ClearCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMONED);
    ClearCardFlag(player, zone, CARD_FLAG_REVIVED_BY_MONSTER_REBORN);
    ClearCardFlag(player, zone, CARD_FLAG_SUMMONED_FROM_GRAVEYARD);
    if (ActionQueue.current.params[1] & SUMMON_PROPER) SetCardFlag(player, zone, CARD_FLAG_PROPERLY_SUMMONED);
    if (ActionQueue.current.params[1] & SUMMON_NORMAL) SetCardFlag(player, zone, CARD_FLAG_NORMAL_SUMMONED);
    if (ActionQueue.current.params[1] & SUMMON_SPECIAL) SetCardFlag(player, zone, CARD_FLAG_SPECIAL_SUMMONED);
    if (ActionQueue.current.params[1] & SUMMON_BY_MONSTER_REBORN)
        SetCardFlag(player, zone, CARD_FLAG_REVIVED_BY_MONSTER_REBORN);
    if (ActionQueue.current.params[1] & SUMMON_FROM_GRAVEYARD)
        SetCardFlag(player, zone, CARD_FLAG_SUMMONED_FROM_GRAVEYARD);
}

void ActionSetSummonFlags(void) {
    u16 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    u16 zone = LOCATION_SLOT(ActionQueue.current.params[0]);
    SetSummonFlags(player, zone);
    ClearCardFlag(player, zone, CARD_FLAG_CANNOT_ATTACK);
    SetCardFlag(player, zone, CARD_FLAG_SUMMONED_THIS_TURN);
    ActionQueue.running = 0;
}
