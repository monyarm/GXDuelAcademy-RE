#include "global.h"
#include "structs/ScreenWork.h"

void PulseColor(u32);
void CyclePasswordGlow(u32);
void PulseTwoColors(u32);

void UpdatePasswordScreenGlow(void) {
    s32 a = 0, b = 0, c = 0;

    switch (PASSWORD_SCREEN->step) {
        case 0:
        case 1:
            a = 2;
            b = 6;
            break;
        case 2:
            a = 2;
            break;
        case 3:
        case 4:
            b = 4;
            c = 4;
            break;
        case 5:
            b = 2;
            break;
    }
    if (a) PulseColor(a);
    if (b) CyclePasswordGlow(b);
    if (c) PulseTwoColors(c);
}
