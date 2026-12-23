#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/TextState.h"

extern u16 card_total_number;

struct Off0
{
    u8 _pad0[8];
    u8 m8;
};
void F_080B2FEC(u32 a0, s32 *a1) {
    s32 v0;
    ((struct Off0 *)&TextState)->m8 = 2 | ((struct Off0 *)&TextState)->m8;
    InitTextCanvasClip(29, 2, 1, 12);
    v0 = (u32)(*a1 << 21) >> 21;
    if (v0 <= (s32)card_total_number && v0 != 0) CallFunctionBxR3(4, 3, a1, CardListScreen.unk_1810);
    CopyTextToBg(a0, 0);
    return;
}
