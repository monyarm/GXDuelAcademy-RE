#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"

s32 EffectCut4468(struct CardEffectArgs *args) {
    if (!args->negated) {
        switch ((u32)args->sub_event) {
            case 4:
                InflictDamage(args->player, 5000);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
            case 3:
                GainLifePoints(args->player, 3000);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
        }
    }
    return 0;
}
