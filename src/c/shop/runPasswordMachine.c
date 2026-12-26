#include "global.h"
#include "structs/ScreenWork.h"
u16 InitPasswordScreen(void);
u16 FadeInPasswordScreen(void);
u16 RunPasswordScreen(void);
u16 FadeOutPasswordScreen(void);
u16 ClosePasswordScreen(void);

s32 RunPasswordMachine(void) {
    switch (PASSWORD_SCREEN->screen_step) {
        case 0:
            if (InitPasswordScreen()) PASSWORD_SCREEN->screen_step = 1;
            break;
        case 1:
            if (FadeInPasswordScreen()) PASSWORD_SCREEN->screen_step = 2;
            break;
        case 2:
            if (RunPasswordScreen()) PASSWORD_SCREEN->screen_step = 3;
            break;
        case 3:
            if (FadeOutPasswordScreen()) PASSWORD_SCREEN->screen_step = 4;
            break;
        case 4:
            if (ClosePasswordScreen()) return 1;
            break;
    }
    return 0;
}
