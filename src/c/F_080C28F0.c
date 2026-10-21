#include "global.h"

s32 F_080C28F0(u32 a0) {
    s32 v0;
    switch (a0 - 1) {
        case 0:
            v0 = 0;
            break;
        case 4:
            v0 = 1;
            break;
        case 1:
            v0 = 2;
            break;
        case 2:
            v0 = 3;
            break;
        case 3:
            v0 = 4;
            break;
        case 6:
            v0 = 5;
            break;
        case 5:
            v0 = 6;
            break;
        default:
            v0 = 28;
    }
    return v0;
}
