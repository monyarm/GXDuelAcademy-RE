#include "global.h"
#include "structs/ScreenWork.h"

void PulseColor(u32);
void CyclePasswordGlow(u32);
void PulseTwoColors(u32);

void UpdatePasswordScreenGlow(void) {
    s32 a = 0, b = 0, c = 0;

    switch (PASSWORD_SCREEN->step) {
        case PASSWORD_ENTER:
        case PASSWORD_ALL_DIGITS:
            a = 2;
            b = 6;
            break;
        case PASSWORD_CHECK:
            a = 2;
            break;
        case PASSWORD_ACCEPTED:
        case PASSWORD_ASK_TO_BUY:
            b = 4;
            c = 4;
            break;
        case PASSWORD_REFUSED:
            b = 2;
            break;
    }
    if (a) PulseColor(a);
    if (b) CyclePasswordGlow(b);
    if (c) PulseTwoColors(c);
}
