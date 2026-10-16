#include "global.h"

void F_08018518(u32 a0, u32 a1, u16 a2) {
    CleanupCardActions();
    SendCardToGraveyard(a1, (a0 & 1) << 15 | 1, a2);
    ProcessCardActions();
}
