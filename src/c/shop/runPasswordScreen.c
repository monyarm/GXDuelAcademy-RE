#include "global.h"
#include "structs/ScreenWork.h"

u16 RunPasswordMessage(void);
u16 RunPasswordInput(void);
void ShowPasswordCard(void);
void F_080D638C(void);
void DrawPasswordScreen(void);

s32 RunPasswordScreen(void) {
    u16 done;

    if (PASSWORD_SCREEN->showing_card) {
        ShowPasswordCard();
        return 0;
    }
    if (PASSWORD_SCREEN->box_shown) done = RunPasswordMessage();
    else done = RunPasswordInput();
    F_080D638C();
    DrawPasswordScreen();
    if (done) {
        PASSWORD_SCREEN->points_shown = 0;
        REG_DISPCNT &= ~DISPCNT_BG3;
    }
    return done;
}
