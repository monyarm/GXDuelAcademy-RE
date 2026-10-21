#include "global.h"

void PushFormatStack(u32 a0, s32 *a1, u16 *a2) {
    if (*a2 <= 7) {
        a1[*a2] = a0;
        *a2 = *a2 + 1;
    }
}
