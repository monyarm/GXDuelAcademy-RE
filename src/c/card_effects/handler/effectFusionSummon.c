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
#include "structs/DuelProgress.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 ListFusionMaterials(u32 player, u32 location, u8 *list);
u16 ConditionFusion(struct CardEffectArgs *args, u32 target);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, u32 flags);

/* a Fusion Summon with materials from the hand and the field */
EffectHandlerStep16 EffectFusionSummon(struct CardEffectArgs *args, u32 target) {
    char text[256]; /* then the materials' locations */
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (!ConditionCanActivate(args, target)) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            START_FUSION(ConditionFusion);
            return 127;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            FIND_FUSION_MATERIALS(ListFusionMaterials);
            return 125;
        case 125:
            CHOOSE_FUSION_MATERIALS();
            return 124;
        case 124:
            for (i = 0; i < CHOSEN_FUSION.material_count; i++) text[i] = DuelState.chosen[i].location;
            CleanupCardActions();
            for (i = 0; i < CHOSEN_FUSION.material_count; i++) {
                CardDestination16 destination = 0;

                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_POLYMERIZATION:
                    case CARD_ORD_4867:
                    case CARD_POWER_BOND:
                        destination = CARD_DESTINATION_GRAVEYARD;
                        break;
                    case CARD_FUSION_GATE:
                        destination = CARD_DESTINATION_REMOVED;
                        break;
                }
                SendCardToGraveyard(text[i],
                                    CARD_MOVE_FUSION_MATERIAL | CARD_MOVE_BY(args->player) | destination,
                                    args->location);
            }
            ProcessCardActions();
            PASS_UFOROID_FIGHTER_MATERIALS(text[0], text[1]);
            return 99;
        case 99:
            if (DuelProgress.demo)
                RecordSpecialSummon(args->player, EffectContext.monster_to_summon, 0, 1, 1);
            else RecordSpecialSummonAskPosition(args->player, EffectContext.monster_to_summon, 1, 1);
            SAY_FUSION_QUOTE();
            return EFFECT_HANDLER_STEP_SUMMONED;
        case EFFECT_HANDLER_STEP_SUMMONED:
            COUNT_FUSION_SUMMON();
            return 97;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
