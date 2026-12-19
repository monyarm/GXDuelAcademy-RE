#include "global.h"
#include "structs/SaveData.h"

s32 IsCardUnowned(u16 card) {
    if ((u8)SaveData.cards[card - 1].count != 0) return 0;
    else return 1;
}
