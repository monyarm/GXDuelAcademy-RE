#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void ChangeBattlePosition(u32, u32, u32, u32);

void ChangeSelectedPosition(u16 command) {
    QueueActionParams(ACTION_SET_CARD_FLAG, DuelState.command_location, CARD_FLAG_POSITION_FIXED);
    switch (command) {
        case COMMAND_DEFENSE_POSITION:
        case COMMAND_ATTACK_POSITION:
            ChangeBattlePosition(0, DuelState.command_location, 0, 0);
            break;
    }
    DUEL_FIELD->select.command_running = 0;
}
