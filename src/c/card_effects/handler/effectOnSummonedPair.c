#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/special_summon.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 ConditionOnSummon(struct CardEffectArgs *args, u32 target);

static inline s32 CardIdOf(u32 card) {
    return card_number_to_id[card];
}

/* name: low confidence, shared by Decayed Commander; Vampire Orchis: Special Summons its partner from the hand */
s32 EffectOnSummonedPair(struct CardEffectArgs *args, u32 target) {
    char text[256];
    s32 i;
    enum CardId partner;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionOnSummon(args, target)) return EFFECT_HANDLER_STEP_DONE;
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_DECAYED_COMMANDER:
                        partner = CARD_ZOMBIE_TIGER;
                        break;
                    case CARD_VAMPIRE_ORCHIS:
                        partner = CARD_DES_DENDLE;
                        break;
                    default:
                        return EFFECT_HANDLER_STEP_DONE;
                }
                EffectContext.handler_location = Duelist[args->player].hand[i];
                if (CardIdOf(LOCATION_CARD((u8)EffectContext.handler_location).card) == partner) {
                    if (args->player == 1) {
                        PromptState.answer = 1;
                    } else {
                        ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                                 GetCardNameFromOrdId((u16)CardIdToNumber(partner)));
                        AskYesOrNoQuestion(text);
                    }
                    return EFFECT_HANDLER_STEP_127;
                }
            }
            AskQuestion(str_there_is_no_card_you_can_special_summon);
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_127:
            if (!PromptState.answer) return EFFECT_HANDLER_STEP_DONE;
            RecordSpecialSummonAskPosition(args->player, EffectContext.handler_location, 1, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
