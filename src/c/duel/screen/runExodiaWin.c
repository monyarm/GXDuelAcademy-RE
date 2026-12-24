#include "global.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

u16 F_08083A38(void);
u16 OpenExodiaPicture(void);
u16 F_08083BA8(void);
u16 F_08083DF0(void);
s32 FadeInFromWhite(s32 speed);
void BgResetOffsets(void);
void F_080E6E10(void);

#define NEXT_PICTURE()                \
    do {                              \
        SpecialWinScreen.substep = 0; \
        SpecialWinScreen.step++;      \
    } while (0)

/* 1 at the end or once B is pressed */
s32 RunExodiaWin(void) {
    if (!(SysState.keys_pressed & KEY_B)) {
        switch (SpecialWinScreen.step) {
            case 0:
                if (F_08083A38()) NEXT_PICTURE();
                return 0;
            case 1:
                if (OpenExodiaPicture()) {
                    REG_DISPCNT |= DISPCNT_BG1 | DISPCNT_OBJ;
                    NEXT_PICTURE();
                }
                return 0;
            case 2:
                if (F_08083BA8()) NEXT_PICTURE();
                return 0;
            case 3:
                if (F_08083DF0()) NEXT_PICTURE();
                return 0;
            case 4:
                REG_DISPCNT = DISPCNT_WIN0;
                if (FadeInFromWhite(1)) {
                    BgResetOffsets();
                    REG_DISPCNT = 0;
                    NEXT_PICTURE();
                }
                return 0;
        }
    }
    F_080E6E10();
    return 1;
}
