#include "global.h"
#include "structs/SaveData.h"

/* takes copies of a card out of the trunk */
void RemoveCardFromTrunk(u16 card, s32 count) {
    struct SaveData *save = &SaveData;
    u32 i = card;

    i--;
    if (save->cards[i].count > count) save->cards[i].count = (u8)(save->cards[i].count - count);
    else save->cards[i].count = 0;
}
