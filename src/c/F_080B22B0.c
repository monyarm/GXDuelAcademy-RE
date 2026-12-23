#include "global.h"
#include "structs/CardListScreen.h"

s32 F_080B22B0(void) {
    if (!CardListScreen.unk_1820_15) return 0;
    if (CardListScreen.menu_entry == 0 && CardListScreen.unk_1820_14 == 1) return 1;
    return 0;
}
