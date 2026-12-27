#include "global.h"

void StripTextControlCodes(u8 *a0, u8 *a1) {
    while (*a1 != 0) {
        if (*a1 == 64) a1 += 2;
        *a0++ = *a1++;
    }
    *a0 = 0;
}
