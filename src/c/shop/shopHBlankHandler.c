#include "global.h"
#include "structs/ShopState.h"

/* on each HBlank: below the line 92 + ShopState.text_box_offset the lower background starts again from its top, dimmed */
void ShopHBlankHandler(void) {
    u16 line = REG_VCOUNT;

    if (line >= ShopState.text_box_offset + 92) {
        REG_DISPCNT |= DISPCNT_BG3;
        REG_BLDCNT =
            BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG2 | BLDCNT_BG3) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BG3VOFS = 256 - ShopState.text_box_offset;
    } else {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG2) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        if (line > 91) REG_DISPCNT &= ~DISPCNT_BG3;
        else REG_DISPCNT |= DISPCNT_BG3;
        REG_BG3VOFS = 0;
    }
}
