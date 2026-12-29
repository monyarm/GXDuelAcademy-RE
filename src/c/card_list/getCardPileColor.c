#include "global.h"
#include "game/duel.h"
#include "game/text.h"
#include "structs/CardListParams.h"

/* red for the opponent's */
enum CardListTextColor GetCardPileColor(u16 location)
{
    if (CardListParams.purpose == LIST_SHOWN && CardListParams.pile != 0) {
        if (LIST_PILE_PLAYER(CardListParams.pile)) return CARD_LIST_TEXT_RED;
        return CARD_LIST_TEXT_BLUE;
    }
    if (BIT(location, 7)) return CARD_LIST_TEXT_RED;
    return CARD_LIST_TEXT_BLUE;
}
