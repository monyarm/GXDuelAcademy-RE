#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void FlipFieldCard(u32 player, u32 location, u32);
void ChangeBattlePosition(u32, u32, u32, u32);

/* the command "Set" on a monster that can turn itself face down once a turn (Guardian Sphinx) */
void SetSelectedMonster(void) {
    u32 player = LOCATION_PLAYER(LOCATION_CARD(DuelState.command_location).zone);

    switch (DUEL_FIELD->select.command_step) {
        case 0:
            if (TestCardFlagAt(DuelState.command_location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) {
                if (LOCATION_CARD(DuelState.command_location).defense_position)
                    FlipFieldCard(player, DuelState.command_location, 0);
                else ChangeBattlePosition(player, DuelState.command_location, 1, 0);
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), DuelState.command_location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
            }
            DUEL_FIELD->select.command_step++;
            break;
        default:
            DUEL_FIELD->select.command_running = 0;
            break;
    }
}
