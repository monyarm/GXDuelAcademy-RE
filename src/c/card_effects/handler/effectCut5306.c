#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5306 (Skull Knight #2); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut5306(struct CardEffectArgs *args, s32 target, s32 unused1, s32 unused2)
{
    enum Action action;
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if ((s32)CountEffectCandidates(args->player, CARD_ORD_5306, 0, unused2) > 0) {
            if (ConditionCanActivate(args, target)) {
                if (HasEmptyFieldSlots(args->player)) {
                    RecordSpecialSummonAskPosition(args->player, GetCardListLocation(0), 1, 4);
                }
            }
            return EFFECT_HANDLER_STEP_10;
        }
    }
    if (args->player) {
        action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
    } else {
        action = ACTION_SHUFFLE_DECK;
    }
    QueueAction(action);
    return 0;
}
