#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/text.h"

u16 ConditionCanDraw(struct CardEffectArgs *args, u32 target);

/* draws a card for each Good Goblin Housekeeping in the Graveyard and this one, then puts a card of the hand under
   the Deck */
enum EffectHandlerStep EffectGoodGoblinHousekeeping(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    s32 i, count;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionCanDraw(args, target)) return EFFECT_HANDLER_STEP_DONE;
            count = 1;
            SWITCH_CARDS_IN_PILE(i, args->player, graveyard) {
                case CARD_GOOD_GOBLIN_HOUSEKEEPING:
                    count++;
            }
            DrawCards(args->player, count);
            return 127;
        case 127:
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_your_hand_to_retur, 1);
            AskQuestion(text);
            return 126;
        case 126:
            StartEffectCardList(EFFECT_LIST_HAND, 0);
            OpenEffectCardList(1, LIST_CHOOSE);
            return 125;
        case 125:
            ReturnCardToDeck(args->player, DuelState.chosen[0].location, 0,
                             LOCATION_CARD(args->location).card);
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
