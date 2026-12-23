#include "global.h"
#include "structs/ScreenWork.h"

void F_080D62F0(u32);
void F_080D62A0(u32);
void F_080D633C(u32);

void F_080D638C(void) {
    s32 a = 0, b = 0, c = 0;

    switch (PASSWORD_SCREEN->unk_12_4) {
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
    if (a) F_080D62F0(a);
    if (b) F_080D62A0(b);
    if (c) F_080D633C(c);
}
