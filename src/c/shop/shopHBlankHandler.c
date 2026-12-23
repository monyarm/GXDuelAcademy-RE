#include "global.h"
#include "structs/ShopState.h"

/* on each HBlank: below the line 92 + ShopState.unk_70_27 the lower background starts again from its top, dimmed */
void ShopHBlankHandler(void) {
    u16 line = REG_VCOUNT;

    if (line >= ShopState.unk_70_27 + 92) {
        REG_DISPCNT |= DISPCNT_BG3;
        REG_BLDCNT = 0x3F4C;
        REG_BG3VOFS = 256 - ShopState.unk_70_27;
    } else {
        REG_BLDCNT = 0x3F44;
        if (line > 91) REG_DISPCNT &= ~DISPCNT_BG3;
        else REG_DISPCNT |= DISPCNT_BG3;
        REG_BG3VOFS = 0;
    }
}
