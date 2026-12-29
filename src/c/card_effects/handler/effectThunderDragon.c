#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

/* adds up to 2 Thunder Dragons from the Deck to the hand */
enum EffectHandlerStep EffectThunderDragon(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 2;
            EffectContext.handler_step--;
        case 127:
            for (i = 0; i < Duelist[args->player].deck_count; i++) {
                u32 location = Duelist[args->player].deck[i];

                if (card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_THUNDER_DRAGON) {
                    args->targets[0] = location;
                    if (EffectContext.handler_counter == 2) {
                        PromptState.answer = 1;
                    } else {
                        ReplaceStringInTemplate2(text, str_will_you_add_5_s_7_to_your_hand_from_the,
                                                 GetCardName(location));
                        AskYesOrNoQuestion(text);
                    }
                    return 126;
                }
            }
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_100;
        case 126:
            if (PromptState.answer != 0) {
                MoveCardToHand(args->player, args->targets[0], args->location);
                if (--EffectContext.handler_counter != 0) return 127;
            }
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
