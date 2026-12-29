#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "tokens.h"
#include "game/action.h"
#include "structs/CardPosition.h"
#include "structs/DuelField.h"

void RefreshCardStats(u32 location);

/* parameters: the Token's slot and which Token it is in one byte each, its CARD_PLACE */
void ActionPlaceToken(void) {
    u16 location = LOW_BYTE(ActionQueue.current.params[0]);
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    u16 token = HIGH_BYTE(ActionQueue.current.params[0]);
    u8 to_player = PLACED_PLAYER(ActionQueue.current.params[1]);
    u16 index = PLACED_INDEX(ActionQueue.current.params[1]);
    u16 defense = PLACED_DEFENSE(ActionQueue.current.params[1]);
    struct CardPosition position;

    if (ActionQueue.step == 1) {
        if (!DuelState.screen_running) ActionQueue.running = 0;
    } else if (DUEL_FIELD->select.field[to_player][index] == LOCATION_NONE) {
        DUEL_FIELD->select.field[to_player][index] = location;
        Duelist[player].cards[slot].card = token;
        Duelist[player].cards[slot].zone = PLAYER_ZONE(to_player & 1, ZONE_MONSTER);
        Duelist[player].cards[slot].zone_index = index;
        Duelist[player].cards[slot].defense_position = defense;
        Duelist[player].cards[slot].face_up = 1;
        ClearCardFlagAt(location, CARD_FLAG_CANNOT_ATTACK);
        if (token == TOKEN_TRICKY) SetCardFlagAt(location, CARD_FLAG_CANNOT_ATTACK);
        SetCardFlagAt(location, CARD_FLAG_POSITION_FIXED);
        RefreshCardStats(location);
        position.player = to_player;
        position.zone = ZONE_MONSTER;
        position.index = index;
        position.defense_position = defense;
        position.face_up = 1;
        ShowTokenPutDown(token, &position);
        ActionQueue.step++;
    } else {
        ActionQueue.running = 0;
    }
}
