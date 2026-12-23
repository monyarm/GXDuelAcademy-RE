#include "global.h"
#include "structs/DuelFieldState.h"

void F_08094318(u8 a0, u8 a1, u8 a2, u8 a3, u16 a4) {
    switch (DuelFieldState.layout) {
        case 0:
            F_0807EAA8(a0, a1, a2, a3, a4);
            break;
        case 1:
            F_0807C6D4(a0, a1, a2, a3, a4);
            break;
        case 2:
            DrawPointingHand(a0, a1, a2, a3, a4);
            break;
    }
}
