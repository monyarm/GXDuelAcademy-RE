#include "global.h"
#include "structs/CardListScreen.h"

/* after the chosen one, going around */
enum DeckPart GetNextDeckPart(void)
{
    if (CardListScreen.box_choice < DECK_PART_FUSION) return CardListScreen.box_choice + 1;
    return DECK_PART_ALL;
}
