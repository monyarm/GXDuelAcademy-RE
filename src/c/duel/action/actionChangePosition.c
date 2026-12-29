#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"
#include "game/action.h"
#include "structs/CardPosition.h"
#include "structs/Duelist.h"

void RefreshCardStats(u32 location);

/* parameters: the card, whether it is also turned over */
void ActionChangePosition(void) {
    u16 location = ActionQueue.current.params[0];
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    u32 turns = ActionQueue.current.params[1];
    s32 side = LOCATION_PLAYER(Duelist[player].cards[slot].zone);
    s32 zone = PLACE_ZONE(Duelist[player].cards[slot].zone);
    s32 index = Duelist[player].cards[slot].zone_index;
    s32 face_up = Duelist[player].cards[slot].face_up;
    s32 defense = Duelist[player].cards[slot].defense_position;
    struct CardPosition from, to;

    if (ActionQueue.step == 1) {
        if (!DuelState.screen_running) ActionQueue.running = 0;
        return;
    }
    if (Duelist[player].cards[slot].defense_position) Duelist[player].cards[slot].defense_position = 0;
    else Duelist[player].cards[slot].defense_position = 1;
    if (turns) {
        if (Duelist[player].cards[slot].face_up) Duelist[player].cards[slot].face_up = 0;
        else Duelist[player].cards[slot].face_up = 1;
    }
    RefreshCardStats(location);
    from.player = side;
    from.zone = zone;
    from.index = index;
    from.defense_position = defense;
    from.face_up = face_up;
    to = from;
    to.defense_position = !defense;
    if (turns) to.face_up = !face_up;
    ShowCardMove(Duelist[player].cards[slot].card, &from, &to);
    ActionQueue.step++;
}
