#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ScreenWork.h"

s32 F_080E2634(u32);
void F_080D638C(void);
void F_080D6E3C(void);

s32 F_080D57D8(void) {
    F_080D638C();
    F_080D6E3C();
    if (F_080E2634(SAVE_OPTION_0_3 + 1)) {
        REG_BLDCNT = 0x3F48;
        REG_BLDALPHA = 0x808;
        PASSWORD_SCREEN->unk_10_7 = 1;
        REG_DISPCNT |= DISPCNT_BG3;
        return 1;
    }
    return 0;
}
