#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"

/* lets the player put the top cards of the Deck into an order; in a link duel the Deck is sent afterwards */
enum EffectHandlerStep EffectArrangeDeckTop(struct CardEffectArgs *args)
{
    s32 i;
    s32 count;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_BIG_EYE:
            count = 5;
            break;
        case CARD_FRUITS_OF_KOZAKYS_STUDIES:
            count = 3;
            break;
        default:
            return EFFECT_HANDLER_STEP_DONE;
    }
    if (Duelist[args->player].deck_count < count) count = Duelist[args->player].deck_count;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (Duelist[args->player].deck_count == 0) return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_you_can_change_the_order_of_the_cards);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < count; i++) AddLocationToCardList(Duelist[args->player].deck[i]);
            OpenEffectCardList(count, LIST_PUT_IN_ORDER);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            for (i = 0; i < count; i++) Duelist[args->player].deck[i] = DuelState.chosen[i].location;
            if (!SysState.duel_linked) return EFFECT_HANDLER_STEP_10;
            SendPlayerDeck(args->player);
            return EFFECT_HANDLER_STEP_125;
        case EFFECT_HANDLER_STEP_125:
            if (DuelEngine.deck_delivered) return EFFECT_HANDLER_STEP_10;
            return EFFECT_HANDLER_STEP_125;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
