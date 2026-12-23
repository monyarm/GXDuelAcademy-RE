#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectSupply(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (CountEffectCandidates(args->player, CARD_SUPPLY, 0) > 1) {
                    AskQuestion(str_select_2_fusion_material_monsters_in_the);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
                InitEffectDialogue(0, 2, DuelState.chosen, 1);
                DuelState.unk_1C_30 = 0;
                DuelState.unk_20_0 = 0;
                DuelState.unk_0_0 = 2;
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                CleanupCardActions();
                for (i = 0; i < CardListParams.chosen_count; i++)
                    SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_HAND, args->location);
                ProcessCardActions();
                break;
        }
    }
    return 0;
}
