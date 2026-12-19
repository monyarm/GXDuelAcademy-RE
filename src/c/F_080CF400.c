#include "global.h"

void F_080CF400(u32 a0) {
    switch (a0) {
        case 683:
            ClearFlag(50, a0);
            break;
        case 704:
            ClearFlag(51, a0);
            break;
        case 710:
            ClearFlag(52, a0);
            break;
        case 1142:
            ClearFlag(54, a0);
            break;
        case 1193:
            ClearFlag(55, a0);
            break;
    }
    return;
}
