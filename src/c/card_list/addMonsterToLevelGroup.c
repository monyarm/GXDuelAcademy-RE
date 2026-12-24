#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/Duelist.h"

void AddMonsterToLevelGroup(struct CardListHalf *list, u16 location, u16 entry) {
    ADD_TO_GROUP(list, CARD_GROUP_DUEL_MONSTERS, entry);
    if ((s16)(u32)LOCATION_CARD(location).level <= 4) ADD_TO_GROUP(list, CARD_GROUP_LOW_LEVEL, entry);
    else if ((u32)LOCATION_CARD(location).level <= 6) ADD_TO_GROUP(list, CARD_GROUP_MID_LEVEL, entry);
    else ADD_TO_GROUP(list, CARD_GROUP_HIGH_LEVEL, entry);
    ADD_TO_GROUP(list, CARD_GROUP_ALL, entry);
}
