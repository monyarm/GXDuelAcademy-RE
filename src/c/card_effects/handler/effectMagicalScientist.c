#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

/* Special Summons a Fusion Monster from the Fusion Deck, which is linked to this card */
enum EffectHandlerStep EffectMagicalScientist(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0) {
                if (!ConditionCanActivate(args, target)) return EFFECT_HANDLER_STEP_DONE;
            }
            if (NoEmptyFieldSlots(args->player)) return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return EFFECT_HANDLER_STEP_DONE;
            }
            AskQuestion(str_select_monster_in_the_list_to_special_su_2);
            return 127;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            RecordSpecialSummon(args->player, DuelState.chosen[0].location, 0, 1, 0);
            QueueLinkCardOrZone(args->player, args->location, DuelState.chosen[0].location,
                                CARD_LINK_THIS_TURN);
            return 125;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
