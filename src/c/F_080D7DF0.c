#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ShopState.h"

s32 F_080E2634(u32);

s32 F_080D7DF0(void) {
    if (F_080E2634(SAVE_OPTION_0_3 + 1)) {
        REG_BLDCNT = 0x3F44;
        REG_BLDALPHA = 0x808;
        ShopState.unk_77_5 = 1;
        REG_DISPCNT |= DISPCNT_BG2;
        return 1;
    }
    return 0;
}
