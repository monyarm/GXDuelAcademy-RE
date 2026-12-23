#include "global.h"
#include "structs/CardListScreen.h"

void F_080B6854(u16 level) {
    u16 darkness = level * 4;

    CardListScreen.unk_18EA_0 = darkness;
    REG_BLDCNT = 0xFDF;
    REG_BLDY = darkness;
}
