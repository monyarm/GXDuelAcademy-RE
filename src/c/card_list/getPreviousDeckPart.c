#include "global.h"
#include "structs/CardListScreen.h"

enum DeckPart GetPreviousDeckPart(void)
{
    if (CardListScreen.box_choice != 0) return (u16)(CardListScreen.box_choice - 1);
    return DECK_PART_FUSION;
}
