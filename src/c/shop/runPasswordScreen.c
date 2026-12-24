#include "global.h"
#include "structs/ScreenWork.h"

u16 RunPasswordMessage(void);
u16 F_080D5DF8(void);
void ShowPasswordCard(void);
void F_080D638C(void);
void DrawPasswordScreen(void);

s32 RunPasswordScreen(void) {
    u16 done;

    if (PASSWORD_SCREEN->unk_10_4) {
        ShowPasswordCard();
        return 0;
    }
    if (PASSWORD_SCREEN->unk_10_5) done = RunPasswordMessage();
    else done = F_080D5DF8();
    F_080D638C();
    DrawPasswordScreen();
    if (done) {
        PASSWORD_SCREEN->unk_10_7 = 0;
        REG_DISPCNT &= ~DISPCNT_BG3;
    }
    return done;
}
