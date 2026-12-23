#include "global.h"
#include "structs/SaveData.h"

s32 IsCardUnowned(u16 card) {
    u8 copies = SaveData.cards[card - 1].count;

    if (copies != 0) return 0;
    else return 1;
}
