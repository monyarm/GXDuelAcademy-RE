#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

/* draws the parts of the box that slides in from the right */
void F_08090174(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        AddOamEntry((DuelFieldState.unk_6 + 0x1D8) | (i * 32 + 32) << 16, 0x8080, (i * 128 + 28) | 0x400);
        AddOamEntry((DuelFieldState.unk_6 + 0x1D8) | (i == 1 ? 16 : 104) << 16, 0x4080, 0x11C);
        AddOamEntry((0x108 - DuelFieldState.unk_6) | (i == 1 ? 8 : 112) << 16, 0x4080, 0x114);
    }
    AddOamEntry((DuelFieldState.unk_6 + 0x1E8) | 32 << 16, 0x8000, 0x41E);
}
