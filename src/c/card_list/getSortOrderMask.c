#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "structs/CardListData.h"

s32 GetCardListCard(s32 list, s32 index);

/* the orders that make sense for the cards in the shown column, a bit per enum CardListOrder */
u16 GetSortOrderMask(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    s32 monsters = 0;
    s32 spells = 0;
    s32 traps = 0;
    u16 orders = MASK_BIT(SORT_BY_NUMBER) | MASK_BIT(SORT_BY_NAME);
    s32 i;

    if (CardListData.screen == LIST_SCREEN_DUEL) orders |= MASK_BIT(SORT_BY_LIST_ORDER);
    switch (list->group) {
        case CARD_GROUP_ALL:
        case CARD_GROUP_LOW_LEVEL:
        case CARD_GROUP_MID_LEVEL:
        case CARD_GROUP_HIGH_LEVEL:
            orders |= MASK_BIT(SORT_BY_KIND);
    }
    for (i = 0; i < list->group_counts[list->group]; i++) {
        u16 card = GetCardListCard(CardListData.active_list, list->groups[list->group][i]);

        switch (CARD_STATS_RACE(card_stats[card])) {
            case TYPE_TRAP:
                traps++;
                break;
            case TYPE_SPELL:
                spells++;
                break;
            default:
                monsters++;
                break;
        }
    }
    if (monsters != 0) {
        orders |= MASK_BIT(SORT_BY_ATK);
        orders |= MASK_BIT(SORT_BY_DEF);
        orders |= MASK_BIT(SORT_BY_RACE);
        orders |= MASK_BIT(SORT_BY_ATTRIBUTE);
        orders |= MASK_BIT(SORT_BY_LEVEL);
    }
    if (spells != 0 || traps != 0) orders |= MASK_BIT(SORT_BY_SUBTYPE);
    return orders;
}
