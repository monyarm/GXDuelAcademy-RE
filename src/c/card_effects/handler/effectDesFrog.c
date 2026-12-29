#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"

u16 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 target);

/* Special Summons a Des Frog for each T.A.D.P.O.L.E. in the Graveyard, asked for one by one */
enum EffectHandlerStep EffectDesFrog(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    s32 i;

    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 0;
            SWITCH_CARDS_IN_PILE(i, args->player, graveyard) {
                case CARD_T_A_D_P_O_L_E:
                    EffectContext.handler_counter++;
            }
            if (EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_step--;
        case 127:
            if (!ConditionGraveyardHasMonster(args, target)) return EFFECT_HANDLER_STEP_DONE;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_DES_FROG)));
            AskYesOrNoQuestion(text);
            return 126;
        case 126:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 125;
        case 125:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 124;
        case 124:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            if (--EffectContext.handler_counter) return 127;
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
