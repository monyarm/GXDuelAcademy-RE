#include "global.h"
#include "structs/ShopState.h"
#include "structs/TextState.h"

void CardShopDialogueOptions(u32 a0, u32 a1) {
    s32 v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)&TextState;
    v0 = 2;
    p0[8] = p0[8] | v0;
    F_080DEE70(28, 2);
    v1 = 4097;
    F_080E03B8(1, 1, v1, a0);
    F_080E0A84((u32)&VRAM + 49792, 0);
    p0[8] = v0 | p0[8];
    F_080DEE70(28, 2);
    F_080E03B8(1, 1, v1, a1);
    F_080E0A84((u32)&VRAM + 51584, 0);
    F_080D7190(ShopState.unk_70_13);
}
