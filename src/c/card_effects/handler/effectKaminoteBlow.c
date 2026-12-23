#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u16 ConditionKaminoteBlow(struct CardEffectArgs *args, u32 target);
s32 EffectKaminoteBlow(struct CardEffectArgs *args, u32 target) {
    if (!args->negated && ConditionKaminoteBlow(args, target))
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_CARD_EFFECT), CARD_KAMINOTE_BLOW,
                          ACTION_REFRESH_SELECTED_CARD);
    return 0;
}
