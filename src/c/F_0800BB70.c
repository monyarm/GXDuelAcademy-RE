#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

void F_0800BB70(u32 a0, u16 on) {
    DuelState.unk_18_0 = on;
    if (on == 0) {
        DuelFieldState.unk_14 = 0xFF;
        DuelFieldState.flags &= ~(MASK_BIT(1) | MASK_BIT(4));
    } else {
        DuelFieldState.unk_14 = a0;
        DuelFieldState.flags = (DuelFieldState.flags & ~(MASK_BIT(1) | MASK_BIT(2))) | MASK_BIT(4);
    }
    DuelFieldState.unk_18_0 = 0;
}
