#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionKingsKnight(struct CardEffectArgs *args, u32 target);

/* Special Summons a Jack's Knight from the Deck */
s32 EffectKingsKnight(struct CardEffectArgs *args, u32 target) {
    char text[256];
    s32 i;

    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionKingsKnight(args, target)) break;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_JACKS_KNIGHT)));
            if (args->player == 1) {
                PromptState.answer = 1;
                return 126;
            }
            AskYesOrNoQuestion(text);
            return 127;
        case 127:
            if (PromptState.answer == 0) return 0;
            else return 126;
        case 126:
            for (i = 0; i < Duelist[args->player].deck_count; i++) {
                u32 location = Duelist[args->player].deck[i];

                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    case CARD_JACKS_KNIGHT:
                        RecordMonsterSet(args->player, location, 1, 0);
                        return 10;
                }
            }
            return 0;
    }
    return 0;
}
