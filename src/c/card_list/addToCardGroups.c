#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/CardStats.h"

/* adds an entry of a list to the groups its card belongs to */
void AddToCardGroups(struct CardListHalf *list, u16 card, u16 entry) {
    switch (CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
            ADD_TO_GROUP(list, CARD_GROUP_SPELL, entry);
            break;
        case TYPE_TRAP:
            ADD_TO_GROUP(list, CARD_GROUP_TRAP, entry);
            break;
        default:
            switch ((s32)CARD_STATS_CATEGORY(card_stats[card])) {
                case CATEGORY_NORMAL:
                    ADD_TO_GROUP(list, CARD_GROUP_NORMAL, entry);
                    break;
                case CATEGORY_EFFECT:
                    ADD_TO_GROUP(list, CARD_GROUP_EFFECT, entry);
                    break;
                case CATEGORY_FUSION:
                    ADD_TO_GROUP(list, CARD_GROUP_FUSION, entry);
                    break;
                case CATEGORY_RITUAL:
                    ADD_TO_GROUP(list, CARD_GROUP_RITUAL, entry);
                    break;
            }
            if (CARD_STATS_LEVEL(card_stats[card]) <= 4) ADD_TO_GROUP(list, CARD_GROUP_LOW_LEVEL, entry);
            else if (CARD_STATS_LEVEL(card_stats[card]) <= 6) ADD_TO_GROUP(list, CARD_GROUP_MID_LEVEL, entry);
            else ADD_TO_GROUP(list, CARD_GROUP_HIGH_LEVEL, entry);
            break;
    }
    ADD_TO_GROUP(list, CARD_GROUP_ALL, entry);
}
