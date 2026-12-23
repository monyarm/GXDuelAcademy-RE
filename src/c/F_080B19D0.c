#include "global.h"
#include "structs/CardListScreen.h"

s32 F_080B19D0(void) {
    if (CardListScreen.unk_1820_10 != 0) return (u16)(CardListScreen.unk_1820_10 - 1);
    return 3;
}
