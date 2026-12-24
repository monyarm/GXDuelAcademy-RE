#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectTurnFaceDown(struct CardEffectArgs *args, u32 target) {
    if (args->negated) return 0;
    if (ConditionTurnFaceDown(args, target)) {
        if (LOCATION_CARD(args->location).defense_position) FlipFieldCard(args->player, args->location, 0);
        else ChangeBattlePosition(args->player, args->location, 1, 0);
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    }
}
