#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

void LoadCommandMenu(u32 mask);
s32 AnimateCommandMenuOpening(void);

/* starts on the first choice of the mask; returns 1 once it is done */
s32 OpenCommandMenu(u32 mask) {
    if (DuelFieldState.step == 0) {
        DuelState.command = 0;
        while (!(mask & MASK_BIT((u8)DuelState.command))) DuelState.command++;
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
        LoadCommandMenu(mask);
        DuelFieldState.step++;
    }
    if (AnimateCommandMenuOpening()) {
        DuelFieldState.step = 0;
        return 1;
    }
    return 0;
}
