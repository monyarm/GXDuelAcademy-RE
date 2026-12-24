#include "global.h"
#include "structs/CardListScreen.h"

void SetPopupDarkness(u16 level) {
    u16 darkness = level * 4;

    CardListScreen.popup_darkness = darkness;
    REG_BLDCNT = 0xFDF;
    REG_BLDY = darkness;
}
