#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"

s32 ConditionBeckoningLight(struct CardEffectArgs *args, u32 target);
void SendCardToGraveyard(u32 location, CardDestination16 reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* discards the hand, then takes as many LIGHT Monsters from the Graveyard */
enum EffectHandlerStep EffectBeckoningLight(struct CardEffectArgs *args, u32 target)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionBeckoningLight(args, target)) return EFFECT_HANDLER_STEP_DONE;
            CleanupCardActions();
            for (i = 0; i < Duelist[args->player].hand_count; i++)
                SendCardToGraveyard(Duelist[args->player].hand[i],
                                    CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_GRAVEYARD,
                                    args->location);
            ProcessCardActions();
            args->target_count = 0;
            AddEffectTargetU16(args, Duelist[args->player].hand_count);
            return 127;
        case 127:
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(TARGETS_AS_NUMBER(args, 0), LIST_CHOOSE);
            return 126;
        case 126:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_HAND, args->location);
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
