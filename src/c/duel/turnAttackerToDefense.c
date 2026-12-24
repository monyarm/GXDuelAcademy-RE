#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

u16 TestCardFlagAt(u32 location, u32 flag);
void F_0801A2BC(u32 player, u32 location, u32);
void ChangeBattlePosition(u32, u32, u32, u32);

/* the monster that attacked changes its position when its effect says so (Goblin Attack Force) */
void TurnAttackerToDefense(void) {
    u32 player = LOCATION_PLAYER(LOCATION_CARD(DuelState.unk_1C_9).zone);

    if (DUEL_FIELD->select.unk_59_1 == 0) {
        if (TestCardFlagAt(DuelState.unk_1C_9, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) {
            if (LOCATION_CARD(DuelState.unk_1C_9).defense_position) F_0801A2BC(player, DuelState.unk_1C_9, 0);
            else ChangeBattlePosition(player, DuelState.unk_1C_9, 1, 0);
            QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), DuelState.unk_1C_9,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
        }
        DUEL_FIELD->select.unk_59_1++;
    } else {
        DUEL_FIELD->select.unk_59_0 = 0;
    }
}
