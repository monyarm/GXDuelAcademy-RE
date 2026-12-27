#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

/* 0 left, 1 center, 2 right; not while the box is in use */
void DialogSetTextAlignment(u32 alignment) {
    if (SysState.dialogue != NULL && !(SysState.dialogue->flags & 1)) {
        if (alignment > 2) alignment = 2;
        SysState.dialogue->flags = (SysState.dialogue->flags & ~6) | alignment * 2;
    }
}
