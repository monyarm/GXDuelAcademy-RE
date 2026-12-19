#include "global.h"
#include "structs/SaveData.h"

s32 F_080B7064(u16 a0) {
    if ((u8)SaveData.cards[a0 - 1].count != 0) return 0;
    else return 1;
}
