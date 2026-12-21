#include "global.h"

s32 StringIsDifferent(u8 *a0, u8 *a1, s32 a2) {
    while (a2 != 0) {
        if (*a0++ != *a1++) return 1;
        a2--;
    }
    return 0;
}
