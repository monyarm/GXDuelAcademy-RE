#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4657(struct CardEffectArgs *args)
{
    s16 player;
    s16 slot;
    if (args->event == CARD_EFFECT_EVENT_ATTACK_DECLARED) {
        player = CARD_EFFECT_ARGS_ATTACKER_PLAYER(args);
        slot = CARD_EFFECT_ARGS_ATTACKER_SLOT(args);
        if (GetMonsterCardNumber(player, slot) != 0) {
            if (IsMonsterInDefensePosition(player, slot) == 0 && args->player != player)
                ChangeBattlePosition(player, slot, 0, 0);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
