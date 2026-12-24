#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/CardStats.h"

/* adds an entry of a list to the groups its card belongs to: 0 all, 1 to 3 monsters by level, 4 Spells, 5 Traps,
   6 to 9 monsters by category */
void AddToCardGroups(struct CardListHalf *list, u16 card, u16 entry) {
    switch (CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
            list->unk_12E8[4][list->unk_12C0[4]++] = entry;
            break;
        case TYPE_TRAP:
            list->unk_12E8[5][list->unk_12C0[5]++] = entry;
            break;
        default:
            switch ((s32)CARD_STATS_CATEGORY(card_stats[card])) {
                case CATEGORY_NORMAL:
                    list->unk_12E8[6][list->unk_12C0[6]++] = entry;
                    break;
                case CATEGORY_EFFECT:
                    list->unk_12E8[7][list->unk_12C0[7]++] = entry;
                    break;
                case CATEGORY_FUSION:
                    list->unk_12E8[8][list->unk_12C0[8]++] = entry;
                    break;
                case CATEGORY_RITUAL:
                    list->unk_12E8[9][list->unk_12C0[9]++] = entry;
                    break;
            }
            if (CARD_STATS_LEVEL(card_stats[card]) <= 4) list->unk_12E8[1][list->unk_12C0[1]++] = entry;
            else if (CARD_STATS_LEVEL(card_stats[card]) <= 6) list->unk_12E8[2][list->unk_12C0[2]++] = entry;
            else list->unk_12E8[3][list->unk_12C0[3]++] = entry;
            break;
    }
    list->unk_12E8[0][list->unk_12C0[0]++] = entry;
}
