#include "global.h"
#include "structs/CardListScreen.h"

void SetPopupDarkness(u16 level) {
    u16 darkness = level * 4;

    CardListScreen.popup_darkness = darkness;
    REG_BLDCNT =
        BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL) | BLDCNT_BOT(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
    REG_BLDY = darkness;
}
