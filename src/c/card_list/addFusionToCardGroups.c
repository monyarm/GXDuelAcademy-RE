#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"

u16 GetFusionMaterialCount(u16 card);
s32 IsEffectMonster(u16 card);

void AddFusionToCardGroups(struct CardListHalf *list, u16 card, u16 entry) {
    u16 materials;

    if (CARD_STATS_LEVEL(card_stats[card]) <= 4) ADD_TO_GROUP(list, CARD_GROUP_LOW_LEVEL, entry);
    else if (CARD_STATS_LEVEL(card_stats[card]) <= 6) ADD_TO_GROUP(list, CARD_GROUP_MID_LEVEL, entry);
    else ADD_TO_GROUP(list, CARD_GROUP_HIGH_LEVEL, entry);
    materials = GetFusionMaterialCount(card);
    if (materials == 2) ADD_TO_GROUP(list, CARD_GROUP_TWO_MATERIALS, entry);
    else if (materials > 2) ADD_TO_GROUP(list, CARD_GROUP_MORE_MATERIALS, entry);
    if (IsEffectMonster(card)) ADD_TO_GROUP(list, CARD_GROUP_EFFECT_FUSION, entry);
    ADD_TO_GROUP(list, CARD_GROUP_ALL, entry);
}
