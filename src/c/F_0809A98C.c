#include "global.h"
#include "structs/DuelFieldState.h"

void F_0809A98C(u32 a0) {
    s32 v0;
    ObjAnimeSetAnim((u32)&DuelFieldState + 56, 3, 1);
    ObjAnimeDraw((u32)&DuelFieldState + 56, -a0 + (128 << 2) << 16, 0, 2);
    v0 = 0;
    do {
        AddOamEntry(v0 << 5 | (130 << 2) - a0 << 16, 129 << 7, (u16)((v0 << 2) + (224 << 1) | 128 << 3),
                    128 << 3);
        v0 = v0 + 1;
    } while (v0 <= 7);
}
