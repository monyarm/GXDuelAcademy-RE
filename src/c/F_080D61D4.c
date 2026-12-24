#include "global.h"
#include "structs/ScreenWork.h"
u16 InitPasswordScreen(void);
u16 FadeInPasswordScreen(void);
u16 RunPasswordScreen(void);
u16 FadeOutPasswordScreen(void);
u16 ClosePasswordScreen(void);

s32 F_080D61D4(void) {
    switch (ScreenWork.unk_10_12) {
        case 0:
            if (InitPasswordScreen()) ScreenWork.unk_10_12 = 1;
            break;
        case 1:
            if (FadeInPasswordScreen()) ScreenWork.unk_10_12 = 2;
            break;
        case 2:
            if (RunPasswordScreen()) ScreenWork.unk_10_12 = 3;
            break;
        case 3:
            if (FadeOutPasswordScreen()) ScreenWork.unk_10_12 = 4;
            break;
        case 4:
            if (ClosePasswordScreen()) return 1;
            break;
    }
    return 0;
}
