#include "global.h"
#include "game/text.h"
#include "structs/ShopState.h"
#include "structs/TextState.h"

void CardShopDialogueOptions(u32 a0, u32 a1) {
    s32 v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)&TextState;
    v0 = 2;
    p0[8] = p0[8] | v0;
    InitTextCanvas(28, 2);
    v1 = TEXT_SHADOW | 1;
    DrawText(1, 1, v1, a0);
    CopyTextToBg((u32)&VRAM + 49792, 0);
    p0[8] = v0 | p0[8];
    InitTextCanvas(28, 2);
    DrawText(1, 1, v1, a1);
    CopyTextToBg((u32)&VRAM + 51584, 0);
    DrawYesNoAnswers(ShopState.yes_no_choice);
}
