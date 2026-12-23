#include "global.h"
#include "structs/DuelState.h"

void InitEffectDialogue(u32, u32, void *, u32);

void F_0800BAB0(u16 a, u16 b) {
    InitEffectDialogue(0, 0, NULL, ((b & 1) << 15) | ((a & 15) << 11));
    DuelState.unk_1C_30 = 0;
    DuelState.unk_0_0 = 2;
}
