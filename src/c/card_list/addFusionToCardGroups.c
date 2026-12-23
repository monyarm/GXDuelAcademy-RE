#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"

u16 GetFusionMaterialCount(u16 card);
s32 IsEffectMonster(u16 card);

/* adds a Fusion Monster to the groups of a list it belongs to: by level, by its number of materials, effect */
void AddFusionToCardGroups(struct CardListHalf *list, u16 card, u16 entry) {
    u16 materials;

    if (CARD_STATS_LEVEL(card_stats[card]) <= 4) list->unk_12E8[1][list->unk_12C0[1]++] = entry;
    else if (CARD_STATS_LEVEL(card_stats[card]) <= 6) list->unk_12E8[2][list->unk_12C0[2]++] = entry;
    else list->unk_12E8[3][list->unk_12C0[3]++] = entry;
    materials = GetFusionMaterialCount(card);
    if (materials == 2) list->unk_12E8[4][list->unk_12C0[4]++] = entry;
    else if (materials > 2) list->unk_12E8[5][list->unk_12C0[5]++] = entry;
    if (IsEffectMonster(card)) list->unk_12E8[6][list->unk_12C0[6]++] = entry;
    list->unk_12E8[0][list->unk_12C0[0]++] = entry;
}
