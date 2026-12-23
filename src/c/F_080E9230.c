#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
u16 FadeOut(u32 speed);
void F_080E84C0(void);
void F_080E6E10(void);
extern struct
{
    u16 unk_0;
    u16 unk_2;
} work asm("ScreenWork");

/* fades out and picks the next step by what was chosen */
u32 F_080E9230(void) {
    u16 done = FadeOut(SAVE_ANIMATION_SPEED + 1);

    F_080E84C0();
    F_080E6E10();
    if (done == 1) {
        REG_DISPCNT &= 0xF0FF;
        switch (work.unk_2) {
            case 0:
                if (work.unk_0 == 0) SysState.step_1 = 11;
                break;
            case 1:
                SysState.unk_202_0 = 1;
                SysState.step_1 = 12;
                break;
        }
    }
    return done;
}
