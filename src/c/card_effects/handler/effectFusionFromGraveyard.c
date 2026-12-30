#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/fusion_effect.h"
#include "strings/system_string.h"
#include "structs/AiWork.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 ListGraveyardFusionMaterials(u32 player, u32 location, u8 *list);
u16 ConditionFusionFromGraveyard(struct CardEffectArgs *args, u32 target);

/* a Fusion Summon that removes the materials, on the field or in the Graveyard, from play */
EffectHandlerStep16 EffectFusionFromGraveyard(struct CardEffectArgs *args, u32 target) {
    char text[256]; /* then the materials' locations */
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            START_FUSION(ConditionFusionFromGraveyard);
            return 127;
        case 127:
            /* without the last argument, which should be 1; what the register happens to hold is not 0 either */
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card]);
            return 126;
        case 126:
            FIND_FUSION_MATERIALS(ListGraveyardFusionMaterials);
            return 125;
        case 125:
            CHOOSE_FUSION_MATERIALS();
            return 124;
        case 124:
            for (i = 0; i < CHOSEN_FUSION.material_count; i++) text[i] = DuelState.chosen[i].location;
            CleanupCardActions();
            for (i = 0; i < CHOSEN_FUSION.material_count; i++)
                SendCardToGraveyard(text[i], CARD_MOVE_FUSION_MATERIAL | CARD_DESTINATION_REMOVED,
                                    args->location);
            ProcessCardActions();
            return 99;
        case 99:
            RecordSpecialSummonAskPosition(args->player, EffectContext.monster_to_summon, 1, 1);
            /* the first two that could be chosen, not the two that were */
            PASS_UFOROID_FIGHTER_MATERIALS(EffectContext.candidate_locations[0],
                                           EffectContext.candidate_locations[1]);
            SAY_FUSION_QUOTE();
            return EFFECT_HANDLER_STEP_SUMMONED;
        case EFFECT_HANDLER_STEP_SUMMONED:
            COUNT_FUSION_SUMMON();
            return 97;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
