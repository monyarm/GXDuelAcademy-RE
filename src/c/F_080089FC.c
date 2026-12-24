#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

void F_08092034(u32 mask);
s32 F_080925D8(void);

/* asks for one of the choices in a mask, starting on the first; returns 1 once it is done */
s32 F_080089FC(u32 mask) {
    if (DuelFieldState.step == 0) {
        DuelState.unk_18_5 = 0;
        while (!(mask & 1 << (u8)DuelState.unk_18_5)) DuelState.unk_18_5++;
        DuelFieldState.flags &= ~0x100;
        F_08092034(mask);
        DuelFieldState.step++;
    }
    if (F_080925D8()) {
        DuelFieldState.step = 0;
        return 1;
    }
    return 0;
}
